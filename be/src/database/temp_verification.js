
        import { PrismaClient } from './src/database/generated/client.js';
        const db = new PrismaClient();
        
        const counts = {
          users: await db.user.count(),
          branches: await db.branch.count(),
          services: await db.service.count(),
          serviceCategories: await db.serviceCategory.count(),
          bookings: await db.booking.count(),
          products: await db.product.count()
        };
        
        console.log('=== THỐNG KÊ DỮ LIỆU ===');
        console.log('Users:', counts.users);
        console.log('Branches:', counts.branches);
        console.log('Service Categories:', counts.serviceCategories);
        console.log('Services:', counts.services);
        console.log('Bookings:', counts.bookings);
        console.log('Products:', counts.products);
        
        await db.$disconnect();
      