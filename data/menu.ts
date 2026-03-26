export type MenuItem = {
  name: string;
  description: string;
  price: string;
};

export const menuHighlights: MenuItem[] = [
  { name: "Saffron Cold Brew", description: "Single-origin brew, saffron foam, orange zest.", price: "₹320" },
  { name: "Truffle Mushroom Croissant", description: "Buttery layers, wild mushrooms, truffle cream.", price: "₹410" },
  { name: "Rose Pistachio Latte", description: "Espresso, rose milk, pistachio dust.", price: "₹290" },
  { name: "Bombay Burrata Toast", description: "Sourdough, burrata, cherry tomato masala.", price: "₹460" }
];
