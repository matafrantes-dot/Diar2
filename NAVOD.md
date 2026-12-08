# Diář masáží – jak aplikaci spustit na Vercelu

Aplikace se skládá ze dvou částí:

- **Supabase** – zdarma databáze s přihlašováním e-mailem. Tady se ukládají klienti a termíny a odtud se synchronizují mezi telefonem a počítačem.
- **Vercel** – zdarma hosting. Tady bude běžet samotná stránka s vlastní adresou, např. `https://diar-masazi.vercel.app`.

Celé nastavení trvá asi 20 minut a dělá se jen jednou.

---

## Krok 1 – Databáze v Supabase

1. Jděte na **https://supabase.com** → **Start your project** a zaregistrujte se (e-mailem nebo přes GitHub).
2. Klikněte **New project**:
   - **Name:** `diar-masazi`
   - **Database Password:** vymyslete silné heslo a uložte si ho (do aplikace ho nepotřebujete)
   - **Region:** `Central EU (Frankfurt)` – data klientů tak zůstanou v EU
   - potvrďte **Create new project** a počkejte asi 2 minuty.
3. V levém menu otevřete **SQL Editor** → **New query**.
4. Otevřete soubor `supabase.sql`, zkopírujte **celý** jeho obsah, vložte ho do editoru a klikněte **Run**.
   Má se objevit „Success. No rows returned“.
5. Otevřete **Project Settings → API** (případně tlačítko **Connect** nahoře nebo **API Keys**) a zkopírujte si:
   - **Project URL** (vypadá jako `https://abcdefgh.supabase.co`)
   - klíč **anon / public** (dlouhý text začínající `eyJ…`, nebo `sb_publishable_…`)
6. Otevřete soubor `config.js` v Poznámkovém bloku a nahraďte obě hodnoty:

   ```js
   window.DIAR_CONFIG = {
     url: "https://abcdefgh.supabase.co",
     key: "eyJhbGciOi…celý klíč…"
   };
   ```

   ⚠️ Použijte jen klíč **anon/public**. Klíč **service_role** (nebo **secret**) do souboru **nikdy** nedávejte.

## Krok 2 – Nahrání na GitHub

Vercel si stránku bere z GitHubu.

1. Zaregistrujte se na **https://github.com** (zdarma).
2. Vpravo nahoře **+** → **New repository**:
   - **Repository name:** `diar-masazi`
   - zvolte **Private**
   - klikněte **Create repository**.
3. Na stránce nového repozitáře klikněte na odkaz **uploading an existing file**.
4. Přetáhněte do okna **všechny soubory a složku `vendor`** z rozbalené složky `diar-masazi`:
   `index.html`, `config.js`, `manifest.webmanifest`, `icon-192.png`, `icon-512.png`, `apple-touch-icon.png`, `supabase.sql`, `NAVOD.md` a složku `vendor`.
5. Dole klikněte **Commit changes**.

## Krok 3 – Zveřejnění na Vercelu

1. Jděte na **https://vercel.com** → **Sign Up** → **Continue with GitHub**.
2. Klikněte **Add New… → Project**, u repozitáře `diar-masazi` dejte **Import**.
3. Nic neměňte (Framework Preset: **Other**) a klikněte **Deploy**.
4. Za chvíli dostanete adresu, např. `https://diar-masazi.vercel.app`. To je vaše aplikace.

## Krok 4 – Propojení adresy se Supabase

Aby fungovaly odkazy v e-mailech (potvrzení účtu, zapomenuté heslo):

1. V Supabase otevřete **Authentication → URL Configuration**.
2. Do **Site URL** vložte adresu z Vercelu (např. `https://diar-masazi.vercel.app`).
3. Do **Redirect URLs** přidejte stejnou adresu a uložte.

## Krok 5 – První přihlášení

1. Otevřete adresu aplikace → **Nemáte účet? Zaregistrujte se** → zadejte e-mail a heslo.
2. Přijde e-mail s potvrzovacím odkazem. Klikněte na něj, otevře se aplikace a jste přihlášená.
3. Na **telefonu** otevřete stejnou adresu a přihlaste se **stejným e-mailem a heslem**.
   - **iPhone:** v Safari tlačítko **Sdílet** → **Přidat na plochu**
   - **Android:** v Chrome menu **⋮** → **Přidat na plochu**

   Aplikace pak má vlastní ikonu jako každá jiná.
4. Vpravo nahoře v aplikaci má svítit zelené **Synchronizováno**. Co zapíšete na telefonu, objeví se na počítači během pár vteřin, a naopak.

---

## Doporučené zabezpečení

Kdo zná adresu, může si založit vlastní účet. Cizí data tím neuvidí (každý účet vidí jen svoje), ale je lepší registraci zavřít:

1. Až se masérka (a případně další lidé) zaregistrují, otevřete v Supabase **Authentication → Sign In / Providers** (nebo **Settings**).
2. Vypněte **Allow new users to sign up** a uložte.

Nové lidi pak přidáte v **Authentication → Users → Add user → Send invitation**.

## Dobré vědět

- **Každý účet má svůj vlastní diář.** Když se přihlásí dva lidé, každý vidí jen svoje klienty a termíny.
- **E-maily z Supabase** (potvrzení, zapomenuté heslo) se v bezplatné verzi posílají jen v malém počtu za hodinu. Pro pár uživatelů to stačí. Pokud nechcete potvrzovat e-mail při registraci, vypněte v **Authentication → Sign In / Providers → Email** volbu **Confirm email**.
- **Bezplatný projekt Supabase** se po zhruba týdnu úplné nečinnosti uspí. Při běžném používání se to nestane. Kdyby ano, v Supabase stačí kliknout na **Restore project**, data zůstanou.
- **Úprava aplikace:** stačí na GitHubu změnit soubor (nebo nahrát nový) a Vercel novou verzi sám zveřejní během minuty.
- **Data z verze v Claude** se sem samy nepřenesou. Je potřeba je zapsat znovu.
- Data klientů (jména, telefony, poznámky) jsou osobní údaje. Databáze je ve vašem účtu Supabase a za jejich ochranu odpovídáte vy.
