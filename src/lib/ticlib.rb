require 'bindata'
require 'ruby-enum'
require 'zlib'

module TIC

	class BinChunk < BinData::Record
		endian :little

		bit3      :bank
		bit5      :_type
		uint16    :_size, value: -> { data.length }
		
		skip length: 1
		
		string :data, :read_length => :_size
	end

	class Chunk
		class Type
			include Ruby::Enum

			define :CHUNK_TILES,        1
			define :CHUNK_SPRITES,      2
			define :CHUNK_COVER_DEP,    3
			define :CHUNK_MAP,          4
			define :CHUNK_CODE,         5
			define :CHUNK_FLAGS,        6
			define :CHUNK_UNUSED_07,    7
			define :CHUNK_UNUSED_08,    8
			define :CHUNK_SAMPLES,      9
			define :CHUNK_WAVEFORM,     10
			define :CHUNK_UNUSED_0B,    11
			define :CHUNK_PALETTE,      12
			define :CHUNK_PATTERNS_DEP, 13
			define :CHUNK_MUSIC,        14
			define :CHUNK_PATTERNS,     15
			define :CHUNK_CODE_ZIP,     16
			define :CHUNK_DEFAULT,      17
			define :CHUNK_SCREEN,       18
			define :CHUNK_BINARY,       19
			define :CHUNK_UNUSED_14,    20
			define :CHUNK_UNUSED_15,    21
			define :CHUNK_UNUSED_16,    22
			define :CHUNK_UNUSED_17,    23
			define :CHUNK_UNUSED_18,    24
			define :CHUNK_UNUSED_19,    25
			define :CHUNK_UNUSED_1A,    26
			define :CHUNK_UNUSED_1B,    27
			define :CHUNK_UNUSED_1C,    28
			define :CHUNK_UNUSED_1D,    29
			define :CHUNK_UNUSED_1E,    30
			define :CHUNK_UNUSED_1F,    31

			def self.to_s sym
				((sym.to_s.split '_') [1..-1].join '-') .downcase
			end

			def self.from_s s
				s.gsub "-" "_"
			end
			
			def self.list; Type::keys.map { |k| Type.to_s k if not k.to_s.start_with? 'CHUNK_UNUSED'}.compact.sort end
		end

		def self.from_file fp
			binc = BinChunk.read fp
			self.new binc
		end
			
		def initialize binc
			@bank = binc.bank.to_i
			@type = Type.key binc._type
			@data = binc.data
		end

		attr_accessor :bank
		attr_accessor :type
		attr_accessor :data
	end

	class File
		def initialize fp
			@chunks = []

			while not fp.eof?
				chunk = Chunk.from_file fp
				@chunks << chunk
			end
		end

		attr_accessor :chunks
	end
end
