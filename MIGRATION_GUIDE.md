# 🔄 Migration Guide - Applying New Improvements to Existing Code

This guide shows you exactly how to update your existing components to use the new production-ready utilities.

---

## 📋 Priority Order

1. **High Priority** - Critical for stability
   - Replace routes with constants
   - Add offline checks to forms
   - Add validation to all forms

2. **Medium Priority** - Improves UX
   - Add debounce to search
   - Compress images before upload
   - Use local storage for preferences

3. **Low Priority** - Nice to have
   - Add logging for debugging
   - Optimize existing images

---

## 1️⃣ Replace Routes with Constants

### ❌ Before
```tsx
import { useNavigate } from 'react-router';

function MyComponent() {
  const navigate = useNavigate();
  
  const goToLogin = () => {
    navigate('/auth/login');
  };
  
  const goToHome = () => {
    navigate('/');
  };
}
```

### ✅ After
```tsx
import { useNavigate } from 'react-router';
import { ROUTES } from '@/Config/constants';

function MyComponent() {
  const navigate = useNavigate();
  
  const goToLogin = () => {
    navigate(ROUTES.LOGIN);
  };
  
  const goToHome = () => {
    navigate(ROUTES.HOME);
  };
}
```

### Files to Update
- `src/AuthPage/Login.tsx`
- `src/AuthPage/Register.tsx`
- `src/AuthPage/ForgetPassword.tsx`
- `src/Components/Navbar.tsx`
- All navigation components

---

## 2️⃣ Add Form Validation

### ❌ Before
```tsx
function LoginForm() {
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  
  const handleSubmit = (e: FormEvent) => {
    e.preventDefault();
    
    if (!email) {
      toast.error('Email is required');
      return;
    }
    
    if (password.length < 8) {
      toast.error('Password must be at least 8 characters');
      return;
    }
    
    // Submit
    login({ email, password });
  };
}
```

### ✅ After
```tsx
import { validateForm, VALIDATION_RULES } from '@/utils/formValidation';

function LoginForm() {
  const [formData, setFormData] = useState({ email: '', password: '' });
  const [errors, setErrors] = useState<Record<string, string>>({});
  
  const handleSubmit = (e: FormEvent) => {
    e.preventDefault();
    
    const validationErrors = validateForm(formData, {
      email: VALIDATION_RULES.email,
      password: VALIDATION_RULES.password
    });
    
    if (Object.keys(validationErrors).length > 0) {
      setErrors(validationErrors);
      return;
    }
    
    // Submit
    login(formData);
  };
  
  return (
    <form onSubmit={handleSubmit}>
      <input 
        value={formData.email}
        onChange={(e) => setFormData({...formData, email: e.target.value})}
      />
      {errors.email && <span className="error">{errors.email}</span>}
      
      <input 
        type="password"
        value={formData.password}
        onChange={(e) => setFormData({...formData, password: e.target.value})}
      />
      {errors.password && <span className="error">{errors.password}</span>}
      
      <button type="submit">Login</button>
    </form>
  );
}
```

### Files to Update
- `src/AuthPage/Login.tsx`
- `src/AuthPage/Register.tsx`
- `src/AuthPage/ForgetPassword.tsx`
- `src/AuthPage/ResetPassword.tsx`
- Any forms in Dashboard

---

## 3️⃣ Add Debounce to Search

### ❌ Before
```tsx
function TurfSearch() {
  const [search, setSearch] = useState('');
  
  useEffect(() => {
    // This runs on EVERY keystroke - too many API calls!
    fetchTurfs(search);
  }, [search]);
  
  return (
    <input 
      value={search}
      onChange={(e) => setSearch(e.target.value)}
    />
  );
}
```

### ✅ After
```tsx
import { useDebounce } from '@/Hooks/useDebounce';

function TurfSearch() {
  const [search, setSearch] = useState('');
  const debouncedSearch = useDebounce(search, 500); // Wait 500ms after typing stops
  
  useEffect(() => {
    // This only runs 500ms after user stops typing
    if (debouncedSearch) {
      fetchTurfs(debouncedSearch);
    }
  }, [debouncedSearch]);
  
  return (
    <input 
      value={search}
      onChange={(e) => setSearch(e.target.value)}
      placeholder="Search turfs..."
    />
  );
}
```

### Files to Update
- `src/Pages/Turfs.tsx` (if has search)
- `src/Components/TurfList.tsx` (if has filter)
- Any search/filter components

---

## 4️⃣ Add Image Compression

### ❌ Before
```tsx
function ImageUpload() {
  const handleFileChange = async (e: ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file) return;
    
    // Upload directly - might be too large!
    const formData = new FormData();
    formData.append('image', file);
    await uploadImage(formData);
  };
  
  return <input type="file" onChange={handleFileChange} />;
}
```

### ✅ After
```tsx
import { validateImageFile, compressImage, formatFileSize } from '@/utils/imageUtils';
import { toast } from 'sonner';

function ImageUpload() {
  const [preview, setPreview] = useState<string | null>(null);
  const [isCompressing, setIsCompressing] = useState(false);
  
  const handleFileChange = async (e: ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file) return;
    
    // Validate
    const { valid, error } = validateImageFile(file);
    if (!valid) {
      toast.error(error);
      return;
    }
    
    try {
      setIsCompressing(true);
      
      // Compress
      const compressed = await compressImage(file, {
        maxWidth: 1920,
        maxHeight: 1080,
        quality: 0.8
      });
      
      // Show preview
      const previewUrl = URL.createObjectURL(compressed);
      setPreview(previewUrl);
      
      // Show size reduction
      const originalSize = formatFileSize(file.size);
      const compressedSize = formatFileSize(compressed.size);
      console.log(`Compressed from ${originalSize} to ${compressedSize}`);
      
      // Upload
      const formData = new FormData();
      formData.append('image', compressed);
      await uploadImage(formData);
      
      toast.success('Image uploaded successfully');
    } catch (error) {
      toast.error('Failed to process image');
    } finally {
      setIsCompressing(false);
    }
  };
  
  return (
    <div>
      <input 
        type="file" 
        accept="image/*" 
        onChange={handleFileChange}
        disabled={isCompressing}
      />
      {isCompressing && <p>Compressing image...</p>}
      {preview && <img src={preview} alt="Preview" />}
    </div>
  );
}
```

### Files to Update
- `src/Dasboard/AdminDashboard/TurfForm.tsx` (or similar)
- Profile picture upload
- Any image upload components

---

## 5️⃣ Add Network Status Check

### ❌ Before
```tsx
function BookingForm() {
  const handleSubmit = async () => {
    // Submit without checking connection
    await createBooking(bookingData);
  };
  
  return <button onClick={handleSubmit}>Book Now</button>;
}
```

### ✅ After
```tsx
import { useNetworkStatus } from '@/Hooks/useNetworkStatus';

function BookingForm() {
  const isOnline = useNetworkStatus();
  
  const handleSubmit = async () => {
    // Check connection first
    if (!isOnline) {
      toast.error('No internet connection. Please check and try again.');
      return;
    }
    
    await createBooking(bookingData);
  };
  
  return (
    <button 
      onClick={handleSubmit}
      disabled={!isOnline}
      className={!isOnline ? 'opacity-50 cursor-not-allowed' : ''}
    >
      {isOnline ? 'Book Now' : 'Offline - Cannot Book'}
    </button>
  );
}
```

### Files to Update
- `src/Components/TurfDetails/BookingPanel.tsx`
- `src/Components/TurfDetails/BkashPaymentModal.tsx`
- All forms that submit data

---

## 6️⃣ Use Local Storage for Preferences

### ❌ Before
```tsx
function ThemeToggle() {
  const [theme, setTheme] = useState('light');
  
  // Theme resets on page refresh!
  
  return (
    <button onClick={() => setTheme(theme === 'light' ? 'dark' : 'light')}>
      Toggle Theme
    </button>
  );
}
```

### ✅ After
```tsx
import { useLocalStorage } from '@/Hooks/useLocalStorage';

function ThemeToggle() {
  // Persists across page reloads
  const [theme, setTheme] = useLocalStorage('theme', 'light');
  
  return (
    <button onClick={() => setTheme(theme === 'light' ? 'dark' : 'light')}>
      Toggle Theme
    </button>
  );
}
```

### Other Use Cases
```tsx
// Remember user's preferred view
const [viewMode, setViewMode] = useLocalStorage('viewMode', 'grid');

// Save search history
const [recentSearches, setRecentSearches] = useLocalStorage<string[]>('recentSearches', []);

// Save recently viewed turfs
const [recentlyViewed, setRecentlyViewed] = useLocalStorage<number[]>('recentlyViewed', []);

// Remember filter preferences
const [filters, setFilters] = useLocalStorage('turfFilters', { 
  priceRange: [0, 5000],
  location: 'all',
  sortBy: 'rating'
});
```

### Files to Consider
- Theme preferences
- View mode (grid/list)
- Filter preferences
- Recently viewed items

---

## 7️⃣ Replace Error Messages with Constants

### ❌ Before
```tsx
try {
  await api.post('/booking', data);
  toast.success('Booking created successfully!');
} catch (error) {
  toast.error('Something went wrong. Please try again.');
}
```

### ✅ After
```tsx
import { SUCCESS_MESSAGES, ERROR_MESSAGES } from '@/Config/constants';
import { getErrorMessage } from '@/lib/apiClient';

try {
  await api.post('/booking', data);
  toast.success(SUCCESS_MESSAGES.BOOKING_SUCCESS);
} catch (error) {
  const message = getErrorMessage(error);
  toast.error(message || ERROR_MESSAGES.GENERIC_ERROR);
}
```

### Files to Update
- All API calls
- All toast notifications
- All error handling

---

## 8️⃣ Replace Magic Numbers with Config

### ❌ Before
```tsx
// Pagination
const [page, setPage] = useState(1);
const [pageSize] = useState(12);

// Cache time
const { data } = useQuery({
  queryKey: ['turfs'],
  queryFn: fetchTurfs,
  staleTime: 300000 // What is this number?
});

// File upload
if (file.size > 5242880) { // What is this number?
  toast.error('File too large');
}
```

### ✅ After
```tsx
import { APP_CONFIG } from '@/Config/constants';

// Pagination
const [page, setPage] = useState(1);
const [pageSize] = useState(APP_CONFIG.DEFAULT_PAGE_SIZE);

// Cache time
const { data } = useQuery({
  queryKey: ['turfs'],
  queryFn: fetchTurfs,
  staleTime: APP_CONFIG.CACHE_TIME.SHORT
});

// File upload
if (file.size > APP_CONFIG.MAX_IMAGE_SIZE) {
  toast.error('File too large');
}
```

### Common Replacements
- `12` → `APP_CONFIG.DEFAULT_PAGE_SIZE`
- `8` → `APP_CONFIG.MIN_PASSWORD_LENGTH`
- `5242880` → `APP_CONFIG.MAX_IMAGE_SIZE`
- `300000` → `APP_CONFIG.CACHE_TIME.SHORT`
- `3000` → `APP_CONFIG.TOAST_DURATION`
- `500` → `APP_CONFIG.DEBOUNCE_DELAY`

---

## 9️⃣ Add Loading States

### ❌ Before
```tsx
function TurfList() {
  const { data } = useQuery({
    queryKey: ['turfs'],
    queryFn: fetchTurfs
  });
  
  return (
    <div>
      {data?.map(turf => <TurfCard key={turf.id} turf={turf} />)}
    </div>
  );
}
```

### ✅ After
```tsx
import TurfCardSkeleton from '@/Components/TurfCardSkeleton';

function TurfList() {
  const { data, isLoading, isError, error } = useQuery({
    queryKey: ['turfs'],
    queryFn: fetchTurfs
  });
  
  if (isLoading) {
    return (
      <div className="grid grid-cols-3 gap-4">
        {Array.from({ length: 6 }).map((_, i) => (
          <TurfCardSkeleton key={i} />
        ))}
      </div>
    );
  }
  
  if (isError) {
    return (
      <div className="text-center py-8">
        <p className="text-red-500">{getErrorMessage(error)}</p>
        <button onClick={() => refetch()}>Retry</button>
      </div>
    );
  }
  
  if (!data || data.length === 0) {
    return <p className="text-center py-8">No turfs found</p>;
  }
  
  return (
    <div className="grid grid-cols-3 gap-4">
      {data.map(turf => <TurfCard key={turf.id} turf={turf} />)}
    </div>
  );
}
```

---

## 🎯 Step-by-Step Migration Plan

### Week 1: Critical Updates
1. ✅ ErrorBoundary (Already done)
2. ✅ OfflineIndicator (Already done)
3. Replace all routes with `ROUTES` constants
4. Add validation to auth forms (Login, Register, Reset Password)

### Week 2: UX Improvements
5. Add debounce to search/filter components
6. Add network checks to all form submissions
7. Replace error/success messages with constants

### Week 3: Optimization
8. Add image compression to upload components
9. Replace all magic numbers with `APP_CONFIG`
10. Add loading states to all data fetching

### Week 4: Polish
11. Use localStorage for user preferences
12. Add proper error handling everywhere
13. Test everything thoroughly

---

## 📝 Testing After Migration

For each updated component:

1. **Functionality Test**
   - Does it still work as before?
   - Are all features working?

2. **Error Test**
   - Does it show proper error messages?
   - Does it handle offline gracefully?

3. **Performance Test**
   - Is search debounced?
   - Are images compressed?

4. **UX Test**
   - Are loading states visible?
   - Are error messages user-friendly?

---

## 🆘 Common Issues & Solutions

### Issue: "Cannot find module '@/Config/constants'"
**Solution**: Make sure tsconfig.json has path alias:
```json
{
  "compilerOptions": {
    "baseUrl": ".",
    "paths": {
      "@/*": ["./src/*"]
    }
  }
}
```

### Issue: Type errors with validation
**Solution**: Use proper types:
```tsx
const [errors, setErrors] = useState<Record<string, string>>({});
```

### Issue: LocalStorage not updating
**Solution**: Make sure you're calling the setter:
```tsx
const [value, setValue] = useLocalStorage('key', 'default');
setValue('newValue'); // ✅ Correct
value = 'newValue';   // ❌ Won't work
```

---

## ✅ Migration Checklist

Copy this checklist and check off as you go:

**Auth Pages:**
- [ ] Login.tsx - Add validation
- [ ] Register.tsx - Add validation
- [ ] ForgetPassword.tsx - Add validation
- [ ] ResetPassword.tsx - Add validation

**Search/Filter:**
- [ ] Turfs.tsx - Add debounce
- [ ] TurfList.tsx - Add debounce

**Forms:**
- [ ] All forms - Add network check
- [ ] All forms - Add validation
- [ ] All forms - Replace constants

**Images:**
- [ ] Turf upload - Add compression
- [ ] Profile picture - Add compression

**Navigation:**
- [ ] Navbar - Replace routes
- [ ] All Link components - Replace routes

**Messages:**
- [ ] All toast.success - Use SUCCESS_MESSAGES
- [ ] All toast.error - Use ERROR_MESSAGES

**Config:**
- [ ] Replace all magic numbers
- [ ] Replace all hardcoded timeouts
- [ ] Replace all size limits

---

**Need Help?** Refer to `PRODUCTION_IMPROVEMENTS.md` for detailed examples!
