RSpec.describe 'Product Page', type: :system do
  before do
    FactoryBot.create(:product)
  end

  it "shows name, description, price, and image of a product" do
    visit "/products/1"
    expect(page).to have_text("Cake Slice")
    expect(page).to have_text("A slice of cake!")
    expect(page).to have_text("4.99")

    filename = File.basename(page.find('img')['src'])
    expect(filename).to match(/^cake-slice-.*\.png$/)
  end

  it "shows a button for adding the product to the cart" do
    visit "/products/1"
    expect(page).to have_button('Add to Cart')
  end

  context "when clicking on adding to the cart" do
    xit "redirects to the cart page" do
    end
  end
end
