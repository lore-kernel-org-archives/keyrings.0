Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687942;
	b=H9hS80XLaKXm8TJMHiQMv1sD9WqY1poeQbc3Rb1j/MOSa/BNzvqDoFNz7Kpt/tS7KZbY
	 uq6qMqNb1TD6sTqMax1RwBNxrDnKinQkh5V74pXDcmrXEaHq8lZmtLtjpc0lrdRGrI5D8
	 2ncBYFzPY22p+toZAtXFYHxw0dD67H9cLfJD3Ppc4tNZpVbORhvsTRvOEYwqoFD4bXRRU
	 0z63LKmEyqQoEgVGGvUJZvthhi/tY5yexEP5FndqapvSOWcUke+0Vn1PJdwaJyJKMBByp
	 kgD6SIdoAXW26migFqbD7M5tK2wvfOJkWLCg8jDzDmOAzkipdjzpyEqvl8anlyOqWrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687942;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZiRxEEpiqtSJTDSS6ZUnZTfwpdA+jICxkvOMOuPdoW4=;
	b=OK31a3kuSBT/YhjXvLE8hLWjZv1x/07CSD8w4SDCo5qBraeil5ULJapLvBJJGDkBHBnC
	 huzAR3Q2a1dI82GPKvhiEBhX4GdAkkyV3xx2qPdCqUPh8kFQigKdKoUcP9bnGe/uWlycH
	 5zwpLOW3TAniIseGSbcXR3ts8V/dxPIYyLmczbnKI5H8Ez4gMK0mN0nj4fiihOesSXVFM
	 bMuUTmoBrhZhMkfiWqgyAFrDXDKAsvhm6fkGugT+VOHmraO6m9xQXYRz/CQPYsOvieYJ7
	 Ym6Eh2onZaJBQ2oT4ADUdhqpGMw9HUBKF+dHQQDMSXN7EFLK2tPDLkDLSCZDnJwIqQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcFdnCS5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF896606A31F;
	Thu, 31 Dec 2026 03:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcFdnCS5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 210691F000DB;
	Thu, 31 Dec 2026 03:32:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798687941;
	bh=ZiRxEEpiqtSJTDSS6ZUnZTfwpdA+jICxkvOMOuPdoW4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TcFdnCS5EX9PVY5PrkpI4ndfKI/Ttel0A/frNunBpIdQplLLfcipLf/a8OPndIwue
	 7ffmUd0l0vgWbIX6Ai3fzCKtMIX/0/1i8hi4+AKz8hK1hKivWVXY0diPLFsGA96vfD
	 5KrPgPwwQG0Au86l4r0Ks6cakbLghNXr53e8icaia+kSOdzDbQKG+r9pEc86YNSt0O
	 93W05yXWUZhtL54ZbtY45d/h8HmVAb0e1iBOMqsxz4d13SRVNuny6K9Fpxse3c/xUG
	 LcSguzBtrIBWOV6+pOtyHNYup3krl9oDh4dDWpShsGZnLzKA14x7WkoaeIIrk0KDXH
	 jH1BE5IbW1aAw==
Message-ID: <sashiko-outbox-293539@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] KEYS: Drop key_serial_lock before proc_keys_show()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-security-module@vger.kernel.org, "David Howells" <dhowells@redhat.com>, "James
 Morris" <jmorris@namei.org>, "Lee Seong Hyeon" <ihopenre@gmail.com>, "Paul
 Moore" <paul@paul-moore.com>, "Serge E. Hallyn" <serge@hallyn.com>
In-Reply-To: <20261231031959.943157-3-jarkko@kernel.org>
References: <20261231031959.943157-1-jarkko@kernel.org>
 <20261231031959.943157-3-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 03:32:20 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] keys: unbroken rcu_read_lock() across O(N log N) /proc/keys
  scan stalls RCU
- [Medium] keys: O(N log N) per-key find_ge_key() and lock churn in
  proc_keys_next()
- [Low] keys: wrong exclusive RCU context annotations on
  proc_keys_start()/stop()
--

commit 8d900ddc20fd110160048e875de941741453d6c8
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: Drop key_serial_lock before proc_keys_show()

This commit stops holding key_serial_lock across proc_keys_show() by
limiting the spinlock to find_ge_key(), holding rcu_read_lock() across
the seq_file iteration instead, and resuming proc_keys_next() by serial
number.

> diff --git a/security/keys/proc.c b/security/keys/proc.c
> index aea06a74d0fe0..171e6663d7b05 100644
> --- a/security/keys/proc.c
> +++ b/security/keys/proc.c

[ ... ]

> @@ -109,51 +95,49 @@ static struct key *find_ge_key(struct seq_file *p, k=
ey_serial_t id)
>  	}
>  }
> =20
> -static void *proc_keys_start(struct seq_file *p, loff_t *_pos)
> -	__acquires(key_serial_lock)
> +/*
> + * Find the first key at or after *_pos.  The caller's RCU read lock kee=
ps the
> + * key alive once key_serial_lock is dropped, but not its place in the t=
ree, so
> + * serial_node must not be used.
> + */
> +static struct key *proc_keys_find(struct seq_file *p, loff_t *_pos)
>  {
> -	key_serial_t pos =3D *_pos;
>  	struct key *key;
> =20
> -	spin_lock(&key_serial_lock);
> -
>  	if (*_pos > INT_MAX)
>  		return NULL;
> -	key =3D find_ge_key(p, pos);
> -	if (!key)
> -		return NULL;
> -	*_pos =3D key->serial;
> -	return &key->serial_node;
> +
> +	spin_lock(&key_serial_lock);
> +	key =3D find_ge_key(p, *_pos);
> +	spin_unlock(&key_serial_lock);
> +
> +	if (key)
> +		*_pos =3D key->serial;
> +	return key;
>  }
> =20
> -static inline key_serial_t key_node_serial(struct rb_node *n)
> +static void *proc_keys_start(struct seq_file *p, loff_t *_pos)
> +	__acquires(RCU)
>  {
> -	struct key *key =3D rb_entry(n, struct key, serial_node);
> -	return key->serial;
> +	rcu_read_lock();
> +	return proc_keys_find(p, _pos);
>  }

[Severity: Medium]
Can holding rcu_read_lock() unbroken from proc_keys_start() through
proc_keys_stop() stall RCU grace periods on large key tables?

When proc_keys_show() skips keys that fail key_task_permission(),
seq_read_iter() leaves m->count at zero and loops through
proc_keys_next() across all unviewable keys without calling
proc_keys_stop().

With up to key_quota_root_maxkeys (1000000) keys, doing an O(log N)
find_ge_key() descent and key_serial_lock acquisition per key inside one
unbroken RCU read-side critical section stalls synchronize_rcu() in
key_garbage_collector() and risks RCU CPU stall warnings.

Since proc_keys_next() ignores v and resumes solely from *_pos,
periodically dropping and reacquiring rcu_read_lock() with
cond_resched() in proc_keys_next() would bound the RCU hold.

> =20
>  static void *proc_keys_next(struct seq_file *p, void *v, loff_t *_pos)
>  {
> -	struct rb_node *n;
> -
> -	n =3D key_serial_next(p, v);
> -	if (n)
> -		*_pos =3D key_node_serial(n);
> -	else
> -		(*_pos)++;
> -	return n;
> +	(*_pos)++;
> +	return proc_keys_find(p, _pos);
>  }

[Severity: Medium]
Does calling proc_keys_find() from proc_keys_next() regress /proc/keys
enumeration to O(N log N) with per-key lock contention?

Previously proc_keys_next() walked key_serial_tree linearly via
rb_next() under a single key_serial_lock acquisition per seq_read_iter()
chunk.  Now every key triggers a global key_serial_lock round-trip and a
root-to-leaf find_ge_key() descent across randomly assigned 31-bit
serials.

On large key tables, especially when an unprivileged reader skips
unviewable keys in a tight loop, this bounces the key_serial_lock
cacheline against key_lookup() and repeatedly triggers
spin_is_contended(&key_serial_lock) bailouts in key_garbage_collector().

Batching a fixed number of keys via rb_next() per key_serial_lock
acquisition would avoid holding the lock across proc_keys_show() without
the O(N log N) and per-key lock regression.

> =20
>  static void proc_keys_stop(struct seq_file *p, void *v)
> -	__releases(key_serial_lock)
> +	__releases(RCU)
>  {
> -	spin_unlock(&key_serial_lock);
> +	rcu_read_unlock();
>  }

[Severity: Low]
Should proc_keys_start() and proc_keys_stop() use __acquires_shared(RCU)
and __releases_shared(RCU) instead of __acquires(RCU) and
__releases(RCU)?

rcu_read_lock() and rcu_read_unlock() use shared context-lock
annotations, so the exclusive annotations here cause an
exclusive-vs-shared capability mismatch under Clang static context
analysis (CONFIG_WARN_CONTEXT_ANALYSIS).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231031959.9431=
57-1-jarkko@kernel.org?part=3D2
