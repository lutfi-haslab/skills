# IDDS React Component Library Guide (`@idds/react`)

`@idds/react` is the official React implementation of the INA Digital Design System.

---

## 1. Installation & Setup

```bash
npm install @idds/react
```

### Global Stylesheet Registration
Import the CSS stylesheet once at your application's root entry (`main.tsx`, `App.tsx`, or `layout.tsx`):

```tsx
import '@idds/react/index.css';
```

---

## 2. Component Reference & Patterns

All components are imported from the package root:
```tsx
import { Button, TextField, SelectDropdown, Modal, Card, Badge, useToast } from '@idds/react';
```

### Buttons (`Button`, `ButtonGroup`)
```tsx
<Button
  hierarchy="primary" // 'primary' | 'secondary' | 'tertiary' | 'link' | 'custom'
  size="md"           // 'sm' | 'md' | 'lg' | 'xl' | '2xl'
  disabled={false}
  prefixIcon={<IconPlus />}
  suffixIcon={<IconChevronRight />}
  onClick={() => handleAction()}
>
  Simpan
</Button>

<ButtonGroup>
  <Button hierarchy="secondary">Batal</Button>
  <Button hierarchy="primary">Lanjutkan</Button>
</ButtonGroup>
```

### Form Inputs (Controlled Pattern)
```tsx
// TextField
<TextField
  label="Nama Lengkap"
  placeholder="Masukkan nama sesuai KTP"
  value={name}
  onChange={(val) => setName(val)}
  status={hasError ? 'error' : 'neutral'} // 'neutral' | 'error' | 'warning' | 'success'
  errorMessage={hasError ? 'Nama wajib diisi' : undefined}
  helperText="Gunakan nama resmi"
  showClearButton
  maxLength={50}
  showCharCount
/>

// Search Input
<InputSearch
  placeholder="Cari layanan ASN..."
  value={searchQuery}
  onChange={(val) => setSearchQuery(val)}
  debounce={300}
  onChangeDebounced={(val) => fetchResults(val)}
/>

// Checkbox & Toggle
<Checkbox
  checked={agree}
  onChange={(val) => setAgree(val)}
  label="Saya menyetujui syarat & ketentuan"
/>

<Toggle
  checked={isNotifEnabled}
  onChange={(val) => setIsNotifEnabled(val)}
  label="Notifikasi Email"
/>
```

### Dropdowns & Selectors (`SelectDropdown`, `Chip`)
```tsx
<SelectDropdown
  options={[
    { label: 'Jakarta', value: 'JKT' },
    { label: 'Surabaya', value: 'SBY' },
    { label: 'Bandung', value: 'BDG' },
  ]}
  selected={selectedCity}
  onSelect={(val) => setSelectedCity(val)}
  placeholder="Pilih Kota Asal"
  searchable
  mandatorySelected // Ensures at least one item remains active
/>

<div className="flex gap-2">
  <Chip label="Semua" selected={activeFilter === 'all'} onClick={() => setActiveFilter('all')} />
  <Chip label="Aktif" selected={activeFilter === 'active'} onClick={() => setActiveFilter('active')} />
</div>
```

### Modals & Dialogs (`Modal`)
```tsx
<Modal
  open={isModalOpen}
  onClose={() => setIsModalOpen(false)}
  title="Konfirmasi Pengajuan"
  size="md" // 'sm' | 'md' | 'lg' | 'xl' | 'full'
  closeOnBackdrop
>
  <div className="space-y-4">
    <p>Apakah Anda yakin data yang diisikan sudah benar?</p>
    <div className="flex justify-end gap-2">
      <Button hierarchy="secondary" onClick={() => setIsModalOpen(false)}>Kembali</Button>
      <Button hierarchy="primary" onClick={confirmSubmit}>Kirim</Button>
    </div>
  </div>
</Modal>
```

### Notifications & Toasts (`ToastProvider` + `useToast`)
Wrap your application with `<ToastProvider>`:
```tsx
// App.tsx
import { ToastProvider } from '@idds/react';

export function App() {
  return (
    <ToastProvider>
      <MainContent />
    </ToastProvider>
  );
}

// In any child component:
import { useToast, Button } from '@idds/react';

export function ActionButton() {
  const { toast } = useToast();

  const handleSave = () => {
    toast({
      state: 'positive', // 'positive' | 'destructive' | 'warning' | 'info'
      title: 'Berhasil',
      description: 'Data pegawai berhasil diperbarui',
    });
  };

  return <Button onClick={handleSave}>Simpan</Button>;
}
```

### Static Alerts (`Alert`)
```tsx
<Alert
  state="warning" // 'info' | 'positive' | 'warning' | 'destructive'
  title="Informasi Pemeliharaan"
  description="Layanan sinkronisasi BKN akan dinonaktifkan sementara pada pukul 23:00 WIB."
/>
```

---

## 3. Complete Example: Form with Validation & Feedback

```tsx
import React, { useState } from 'react';
import {
  Card,
  TextField,
  SelectDropdown,
  Button,
  Badge,
  useToast,
} from '@idds/react';

export function EmployeeForm() {
  const [name, setName] = useState('');
  const [instansi, setInstansi] = useState('');
  const [error, setError] = useState(false);
  const { toast } = useToast();

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    if (!name) {
      setError(true);
      return;
    }
    setError(false);
    toast({
      state: 'positive',
      title: 'Tersimpan',
      description: `Profil ${name} berhasil disimpan.`,
    });
  };

  return (
    <Card className="max-w-lg p-6 space-y-4">
      <div className="flex items-center justify-between">
        <h2 className="text-xl font-semibold">Formulir Verifikasi ASN</h2>
        <Badge text="Wajib" variant="info" type="solid" />
      </div>

      <form onSubmit={handleSubmit} className="space-y-4">
        <TextField
          label="Nama Lengkap"
          placeholder="Sesuai NIP"
          value={name}
          onChange={(val) => { setName(val); setError(false); }}
          status={error ? 'error' : 'neutral'}
          errorMessage={error ? 'Nama lengkap tidak boleh kosong' : undefined}
          showClearButton
        />

        <SelectDropdown
          options={[
            { label: 'Kementerian PANRB', value: 'panrb' },
            { label: 'Badan Kepegawaian Negara', value: 'bkn' },
            { label: 'Lembaga Administrasi Negara', value: 'lan' },
          ]}
          selected={instansi}
          onSelect={(val) => setInstansi(val)}
          placeholder="Pilih Instansi"
          searchable
        />

        <Button hierarchy="primary" type="submit" className="w-full">
          Simpan Data Pegawai
        </Button>
      </form>
    </Card>
  );
}
```
