ActiveAdmin.register Customer do
  # Permit parameters for forms
  permit_params :full_name, :phone_number, :email_address, :notes, :image

  # Index page configuration
  index do
    selectable_column
    id_column
    column :full_name
    column :phone_number
    column :email_address
    column :notes do |customer|
      truncate(customer.notes, length: 50) if customer.notes.present?
    end
    column :image do |customer|
      if customer.image.attached?
        image_tag customer.image, size: "50x50"
      end
    end
    column :created_at
    actions
  end

  # Show page configuration
  show do
    attributes_table do
      row :full_name
      row :phone_number
      row :email_address
      row :notes
      row :image do |customer|
        if customer.image.attached?
          image_tag customer.image, style: "max-width: 200px;"
        end
      end
      row :created_at
      row :updated_at
    end
  end

  # Form configuration
  form do |f|
    f.inputs "Customer Details" do
      f.input :full_name
      f.input :phone_number
      f.input :email_address
      f.input :notes
      f.input :image, as: :file
    end
    f.actions
  end

  # Filters for the index page
  filter :full_name
  filter :email_address
  filter :phone_number
  filter :created_at
end
