FactoryBot.define do
  factory :product do
    name {'Cake Slice'}
    image_url {'products/cake-slice.png'}
    description {'A slice of cake!'}
    selling_price {4.99}
  end
end