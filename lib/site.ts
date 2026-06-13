export const ADMIN_EMAIL = process.env.NEXT_PUBLIC_ADMIN_EMAIL || 'bhaxeno@gmail.com';
export const WHATSAPP = '9779767237388';
export const site = {
  name: 'Arvya Capital', slogan: 'Premium Buy • Sell • Exchange', location: 'Hattigauda, Kathmandu, Nepal', email: 'a.arvyacapital@gmail.com',
  instagram: 'https://www.instagram.com/arvyacapital.np/', facebook: 'https://www.facebook.com/profile.php?id=61590571536057&sk=followers', whatsappUrl: `https://wa.me/${WHATSAPP}`,
};
export const categories = [
  {slug:'cars', name:'Cars', icon:'🚗'}, {slug:'bikes', name:'Bikes', icon:'🏍️'}, {slug:'scooters', name:'Scooters', icon:'🛵'}, {slug:'houses', name:'Houses', icon:'🏠'}, {slug:'land', name:'Land', icon:'🌍'}, {slug:'phones', name:'Phones', icon:'📱'}, {slug:'laptops', name:'Laptops', icon:'💻'}
];
export function npr(v:number|string){ const n=Number(v||0); return 'रु '+n.toLocaleString('en-IN'); }
