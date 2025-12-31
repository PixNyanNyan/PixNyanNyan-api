class PostSerializer < ActiveModel::Serializer
  include Rails.application.routes.url_helpers

  attributes :id, :title, :author, :email, :message, :locked, :is_admin
  attributes :identity_hash, :tripcode, :parent_post_id
  attributes :reply_count, :created_at, :updated_at
  attribute(:image){ image_info }
  attribute(:own_post){ client_matcher }
  has_many(:replies){|s| s.reply_finder }

  def image_info
    return nil unless object.image.attached?

    # ActiveStorage methods
    blob = object.image.blob

    # Variants (processed on demand)
    small_variant = object.image.variant(resize_to_limit: [125, 125], format: :jpg)
    medium_variant = object.image.variant(resize_to_limit: [250, 250], format: :jpg)

    {
      dimensions: object.image_dimensions,
      file_name: blob.filename.to_s,
      file_size: blob.byte_size,
      # Use rails_blob_url or rails_representation_url
      # We use representation url for variants
      url_small: rails_representation_url(small_variant, only_path: true),
      url_medium: rails_representation_url(medium_variant, only_path: true),
      url_orig: rails_blob_url(object.image, only_path: true)
    }
  rescue Module::DelegationError, StandardError => e
    # Fallback or error handling if URL generation fails (e.g. missing host config)
    Rails.logger.error("Image serialization error: #{e.message}")
    nil
  end

  def reply_finder
    replies = instance_options[:replies] || []
    replies[object.id]
  end

  def client_matcher
    object.client_id == instance_options[:client_id].to_s
  end
end
