resource "aws_medialive_channel" "live_cluster_4k" {
  name          = "broadcast-4k-live-channel"
  channel_class = "SINGLE_PIPELINE"
  role_arn      = var.medialive_role_arn

  # 1. Especificação de Entrada
  input_specification {
    codec            = "HEVC"
    input_resolution = "UHD"
    maximum_bitrate  = "MAX_50_MBPS"
  }

  # 2. Conexão do Input
  input_attachments {
    input_id              = var.mediaconnect_dual_input_id
    input_attachment_name = "srt-input-attachment"
  }

  # 3. Destino da Mídia
  destinations {
    id = "mediapackage-destination"
    media_package_settings {
      channel_id = var.mediapackage_ingest_url
    }
  }

  # 4. Configuração do Encoder
  encoder_settings {
    timecode_config {
      source = "EMBEDDED"
    }

    # Configuração de Vídeo 4K (HEVC)
    video_descriptions {
      name   = "video_uhd"
      width  = 3840
      height = 2160

      codec_settings {
        h265_settings {
          profile               = "MAIN_10BIT"
          level                 = "H265_LEVEL_5_1"
          rate_control_mode     = "CBR"
          bitrate               = 20000000
          framerate_numerator   = 60
          framerate_denominator = 1
        }
      }
    }

    # Configuração de Áudio
    audio_descriptions {
      name                = "audio_aac"
      audio_selector_name = "default" # Referência padrão do MediaLive

      codec_settings {
        aac_settings {
          bitrate     = 192000
          coding_mode = "CODING_MODE_2_0"
          sample_rate = 48000
        }
      }
    }

    # Grupo de Saída
    output_groups {
      name = "MediaPackage-Group"

      output_group_settings {
        media_package_group_settings {
          destination {
            destination_ref_id = "mediapackage-destination"
          }
        }
      }

      outputs {
        output_name             = "4k-hevc-output"
        video_description_name  = "video_uhd"
        audio_description_names = ["audio_aac"]

        output_settings {
          media_package_output_settings {}
        }
      }
    }
  }

  tags = var.default_tags
}