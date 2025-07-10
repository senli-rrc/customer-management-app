ActiveAdmin.register Customer do
  # Permit parameters for forms
  permit_params :full_name, :phone_number, :email_address, :province, :notes, :image

  # Index page configuration
  index do
    selectable_column
    id_column
    column :full_name
    column :phone_number
    column :email_address
    column :province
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
      row :province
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
      f.input :province, as: :select, collection: [ "Alberta", "British Columbia", "Manitoba", "New Brunswick", "Newfoundland and Labrador", "Northwest Territories", "Nova Scotia", "Nunavut", "Ontario", "Prince Edward Island", "Quebec", "Saskatchewan", "Yukon" ], include_blank: true
      f.input :notes
      f.input :image, as: :file
    end
    f.actions
  end

  # Filters for the index page
  filter :full_name
  filter :email_address
  filter :phone_number
  filter :province
  filter :created_at
end
