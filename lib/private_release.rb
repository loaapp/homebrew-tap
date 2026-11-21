# frozen_string_literal: true

require "json"
require "download_strategy"

# A release asset of a private GitHub repository, fetched through the GitHub
# API with $HOMEBREW_GITHUB_API_TOKEN (Homebrew dropped its own strategy for
# this from core). The formula's url stays the asset's release URL,
#
#   https://github.com/<owner>/<repo>/releases/download/<tag>/<file>
#
# and this strategy finds the asset by name on the tag's release, then
# downloads it from the API with Accept: application/octet-stream. curl drops
# the Authorization header when GitHub redirects to its storage host.
class GitHubPrivateReleaseDownloadStrategy < CurlDownloadStrategy
  URL = %r{\Ahttps://github\.com/([^/]+)/([^/]+)/releases/download/([^/]+)/([^/]+)\z}

  def initialize(url, name, version, **meta)
    super
    match = URL.match(url)
    raise CurlDownloadStrategyError.new(url, "not a GitHub release asset URL") unless match

    @owner, @repo, @tag, @file = match.captures
  end

  # Resolving the release URL itself would ask github.com without a token, which
  # answers 404 for a private repository: resolve to the asset's API URL instead.
  def resolve_url_basename_time_file_size(url, timeout: nil)
    @resolved ||= begin
      asset = release_asset
      [asset.fetch("url"), @file, nil, asset["size"], "application/octet-stream", false]
    end
  end

  private

  def _fetch(url:, resolved_url:, timeout:)
    curl_download(*auth_headers, "--header", "Accept: application/octet-stream", resolved_url,
                  to: temporary_path, timeout: timeout)
  end

  def release_asset
    api = "https://api.github.com/repos/#{@owner}/#{@repo}/releases/tags/#{@tag}"
    result = curl_output(*auth_headers, "--header", "Accept: application/vnd.github+json", "--fail", api)
    unless result.success?
      raise CurlDownloadStrategyError.new(url, "the release #{@tag} of #{@owner}/#{@repo} could not be read: " \
                                               "check that HOMEBREW_GITHUB_API_TOKEN reads its contents")
    end

    assets = JSON.parse(result.stdout).fetch("assets", [])
    assets.find { |a| a["name"] == @file } ||
      raise(CurlDownloadStrategyError.new(url, "the release #{@tag} has no asset #{@file}"))
  end

  def auth_headers
    token = ENV.fetch("HOMEBREW_GITHUB_API_TOKEN", "")
    if token.empty?
      raise CurlDownloadStrategyError.new(url, "#{@owner}/#{@repo} is private: set HOMEBREW_GITHUB_API_TOKEN " \
                                               "to a token that reads its contents (see the tap's README)")
    end

    ["--header", "Authorization: Bearer #{token}", "--header", "X-GitHub-Api-Version: 2022-11-28"]
  end
end
