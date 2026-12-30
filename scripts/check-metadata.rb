# Fails the build if any file in the built site carries content credentials (C2PA)
# or other generator metadata. Images embedded as data: URIs are decoded and checked too.
# Usage: ruby scripts/check-metadata.rb _site [more files or folders]
MARKERS = /c2pa|jumb[fd]|contentauth|content credentials|digitalsourcetype|trainedalgorithmicmedia/i
DATA_URI = %r{data:[\w/+.-]+;base64,([A-Za-z0-9+/=]+)}n

def markers(bytes)
  bytes = bytes.b
  # Payloads are decoded below. Left in place, their letters can match by chance.
  found = bytes.gsub(DATA_URI, "").scan(Regexp.new(MARKERS.source, Regexp::IGNORECASE | Regexp::NOENCODING))
  bytes.scan(DATA_URI) { |(payload)| found += markers(payload.unpack1("m")) }
  found.map(&:downcase).uniq
end

# Page text may name a model (a paper about GPT-4o, say), so for HTML, CSS and plain text
# look at everything except the visible words: tags, comments and embedded files.
def checked_part(file, bytes)
  return bytes unless file =~ /\.(html?|css|js|txt|xml|json)\z/i
  bytes.b.scan(/<!--.*?-->|<meta[^>]*>|<metadata.*?<\/metadata>|data:[^"')\s]+|xmlns:[^>]*|\/\*.*?\*\//mn).join("\n")
end

abort "Nothing to check" if ARGV.empty?
files = ARGV.flat_map { |p| File.directory?(p) ? Dir.glob("#{p}/**/*", File::FNM_DOTMATCH).select { |f| File.file?(f) } : [p] }
bad = files.map { |f| [f, markers(checked_part(f, File.binread(f)))] }.reject { |_, m| m.empty? }
bad.each { |f, m| warn "#{f}: #{m.join(', ')}" }
abort "Generator metadata found in #{bad.size} file(s). Re-export them without it." unless bad.empty?
puts "Checked #{files.size} files: no generator metadata."
