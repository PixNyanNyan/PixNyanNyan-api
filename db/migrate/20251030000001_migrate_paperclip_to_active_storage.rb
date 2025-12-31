class MigratePaperclipToActiveStorage < ActiveRecord::Migration[5.2]
  def up
    # Iterate through all models that have Paperclip attachments
    # In this case, we know it's Post and the attachment is :image

    # We need to define the model here to avoid loading the app's version which might have updated logic
    # but we need to read the old columns.

    # Use raw SQL or a temporary model class to avoid side effects

    # Paperclip stores:
    # image_file_name
    # image_content_type
    # image_file_size
    # image_updated_at

    # We will assume local storage for Paperclip was used.
    # Paperclip default path: :rails_root/public/system/:class/:attachment/:id_partition/:style/:filename

    Post.find_each do |post|
      next unless post.image_file_name.present?

      # Construct the path to the original file
      # Note: We need to handle ID partition
      id_s = post.id.to_s.rjust(9, '0')
      p1, p2, p3 = id_s[0..2], id_s[3..5], id_s[6..8]

      # Assuming 'original' style is what we want to keep as the main blob
      original_path = Rails.root.join("public", "system", "posts", "images", p1, p2, p3, "original", post.image_file_name)

      if File.exist?(original_path)
        # Create Blob
        blob = ActiveStorage::Blob.create_after_upload!(
          io: File.open(original_path),
          filename: post.image_file_name,
          content_type: post.image_content_type,
          service_name: 'local' # or whatever service you are targeting
        )

        # Attach to record
        ActiveStorage::Attachment.create!(
          name: 'image',
          record: post,
          blob: blob
        )
      end
    end
  end

  def down
    # Irreversible for now as we don't want to complicate rollback of data copy
    # But technically we could delete the attachments
  end
end
