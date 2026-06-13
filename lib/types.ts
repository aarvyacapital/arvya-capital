export type ListingStatus='pending'|'approved'|'rejected';
export type Listing={ id:string; title:string; category:string; price:number; location:string; description:string; image_url:string|null; status:ListingStatus; featured:boolean; user_id?:string|null; contact_name?:string|null; contact_phone?:string|null; created_at?:string; };
export type Inquiry={ id:string; name:string; email:string; phone:string; message:string; listing_id?:string|null; created_at?:string; };
export type SiteContent={ id:string; key:string; value:string; };
