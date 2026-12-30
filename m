Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649014;
	b=tkiF1jr4/cBQ8QGwGgkVvlpH5iRBgBRc3pwbJkWiD5Zg2Cl2UpvYQ1zlSmUNUmN2rU2a
	 LhfbZ/ptHtC+SjgCPr8mMB7uPgZX1Q+7X0kyJTs42BRhjfAj+Re2FHhZ9M4vupYzKjbZa
	 6kQmwnoQTIwFRmqMUAjFEsA0kgaEm5BJgF8/K+aVyGbpmYqPMPAC5CjLf4bG3RBUL1ukl
	 KtR/soN5NSXI5+2wlw4sU9jYC667Aur/iLmzsLWkJ6Y7ddtcp78TgQk7YmiQzSBe3AnLV
	 MNzBebCb6kcNwgBmvYgXFt87OJaimuLjgwk3+Mpwl3Ip8Ia93VTqXVNyI9irGnI2LHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649014;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ODK/NCo9gbUL7X5PgWmv/1Nptf5qc/GJwZaIAi7a/Bk=;
	b=Pg/gyWb6f5jqoRWmYVG+cJgQkndhtj/wrDEM3NrhzqH0kKSt9nwnUD/U/I5Ode+vCPiw
	 uXPEi2DA21uX2MvHWGwaLGRl/cpKSSFoX6/pq0egVGeVezvlm0EuvQnZ0o1lESCXdu2wt
	 ziBhKMxB19NStgyozxQPhRH+y2/n7eLwPD8gamPDZHnZjUY6zctIQ9XeNEOD+YqnpjNf0
	 fQRGwEVbWBvtgafCtfLv4HFnOPcIOs042pIOW7RdgwK3DyDVKteGJajnRCSoIWicclWbS
	 t/ajgTeXnsYypd64f13Syyl7WOdC2EeFmI8qavSz0hDrl2W36OG81CAZKll7Vm9R16A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOsnhZrN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40496606A683;
	Wed, 30 Dec 2026 16:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOsnhZrN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71BE91F000DA;
	Wed, 30 Dec 2026 16:43:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798649013;
	bh=ODK/NCo9gbUL7X5PgWmv/1Nptf5qc/GJwZaIAi7a/Bk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bOsnhZrN5Gi2DHphNydTe27BYpGUsZnoo/xtp9wRFiyEk/xps/NOrsoonuv4j3vtJ
	 RWcpsmCA1jd8BeE9sVacCTRglM3kvHoSR86bx2LDKIgD11+dnkYbq8q562qyChzwOD
	 4APuIcEoYBG5+FuGyvAbLjgzNsJi3N29HHFUH7Eh/4VcaS6DEJutg7qfSPlRZuIpGI
	 ETwbr38feHGv3qx9iAwBIv86tdWv9L/HZIxZe/Ev/eUgc+jbl4c4k+zyBvB/xgOEUC
	 LZqhIYAorMbgVOvCBo7Uv9ZUaiYs6G1bNqg30i3tIvORuC0y7mWsuK22cCZheDdzBa
	 /bgZjVSY37nbA==
Message-ID: <sashiko-outbox-293099@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] KEYS: do not hold key_serial_lock while listing
 /proc/keys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Seong Hyeon" <ihopenre@gmail.com>, dhowells@redhat.com, jarkko@kernel.org
Cc: paul@paul-moore.com, jmorris@namei.org, serge@hallyn.com, keyrings@vger.kernel.org, linux-security-module@vger.kernel.org
In-Reply-To: <20261230163102.1899-3-ihopenre@gmail.com>
References: <20261230163102.1899-1-ihopenre@gmail.com>
 <20261230163102.1899-3-ihopenre@gmail.com>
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
Date: Wed, 30 Dec 2026 16:43:33 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] keys: proc_keys_show() UAF racing keyctl_setperm_key() and key
  type teardown
- [Medium] keys: proc_keys_show() reads key->index_key outside RCU
  racing GC pass 3
- [Medium] keys: proc_keys_next() returns NULL on fatal signal,
  corrupting seq_file pos
- [Medium] keys: proc_keys_next() regresses /proc/keys to O(N log N)
  with lock churn
--

commit 8ca69ad1c43a1bca2b344f7fb864963aad397078
Author: Lee Seong Hyeon <ihopenre@gmail.com>

KEYS: do not hold key_serial_lock while listing /proc/keys

This commit changes /proc/keys iteration to take a reference on the current
key and drop key_serial_lock between keys, while extending the RCU read-side
critical section in proc_keys_show() across the permission check and output.

> diff --git a/security/keys/proc.c b/security/keys/proc.c
> index aea06a74d0fe0..376a3230d040a 100644
> --- a/security/keys/proc.c
> +++ b/security/keys/proc.c

[ ... ]

>  static void *proc_keys_next(struct seq_file *p, void *v, loff_t *_pos)
>  {
> -	struct rb_node *n;
> +	struct key *key =3D v;
> =20
> -	n =3D key_serial_next(p, v);
> -	if (n)
> -		*_pos =3D key_node_serial(n);
> -	else
> -		(*_pos)++;
> -	return n;
> +	*_pos =3D (loff_t)key->serial + 1;
> +	key_put(key);
> +	cond_resched();
> +	if (fatal_signal_pending(current))
> +		return NULL;

[Severity: Medium]
Can returning NULL on a fatal signal here desynchronize the seq_file
position?

seq_operations->next() is expected to return ERR_PTR() on error and NULL
only at end-of-sequence.  When seq_lseek() or a non-contiguous pread() calls
traverse(), a NULL return exits the loop with error =3D=3D 0, so m->read_pos
(and file->f_pos on lseek()) advances to the target offset while m->index
remains at the aborted key serial.

On pread(), seq_read_iter() then falls through to proc_keys_start() and
outputs data from that earlier offset; on lseek(), any surviving task
sharing the open file description will read from the wrong position.

Returning ERR_PTR(-EINTR) here (and checking fatal_signal_pending() in
proc_keys_start()) lets traverse() reset the seq_file state on error.
proc_keys_stop() would also need an IS_ERR(v) check before calling
key_put(v).

> +	return proc_keys_start(p, _pos);
>  }

[Severity: Medium]
Does re-entering proc_keys_start() on every key regress /proc/keys
enumeration to O(N log N) with per-key lock churn?

Previously, proc_keys_next() stepped via rb_next() in O(1) amortized time
under a single key_serial_lock acquisition per buffer fill without touching
key->usage.  Now each mapped key acquires and releases key_serial_lock,
descends key_serial_tree from the root, and performs refcount_inc_not_zero()
and key_put() on cacheline 0 of struct key (shared with serial and
serial_node), even for keys that proc_keys_show() immediately rejects.

On systems with large key trees (key_quota_root_maxkeys defaults to
1,000,000), this adds lock and cacheline contention against concurrent
add_key() and key_lookup() callers.

Since key_garbage_collector() only calls rb_erase() after key->usage reaches
zero, key->serial_node stays linked while proc_keys_next() holds its
reference, so taking key_serial_lock before key_put() would allow advancing
in O(1) via rb_next().

[ ... ]

> @@ -172,15 +155,18 @@ static int proc_keys_show(struct seq_file *m, void =
*v)
>  					   KEYRING_SEARCH_RECURSE),
>  	};

[Severity: Medium]
Does the ctx initializer above guard(rcu)() race with
key_garbage_collector() updating key->type?

ctx.index_key copies key->index_key (which is unioned with key->type) before
guard(rcu)() is entered and without key_serial_lock or key->sem.  Because
proc_keys_show() is now preemptible here, any still-referenced dead key
returned by find_ge_key() has key->type read concurrently with GC pass 3
writing key->type =3D &key_type_dead, and a reader preempted before
guard(rcu)() can retain a stale ctx.index_key.type pointer.

Initializing ctx.index_key inside guard(rcu)() after verifying the key is
not dead and has KEY_POS_VIEW set avoids this data race.

> =20
> +	/* If the key type is being unregistered, the gc clears key->perm and
> +	 * then waits for RCU readers before it changes key->type.
> +	 */
> +	guard(rcu)();

[Severity: High]
Can proc_keys_show() still hit a use-after-free on key->type and
key->payload if keyctl_setperm_key() races with key type unregistration?

key_garbage_collector() pass 1 clears key->perm without holding key->sem,
while keyctl_setperm_key() overwrites key->perm under key->sem without
checking KEY_FLAG_DEAD.  Pass 2 never clears key->perm again, and pass 3
skips synchronize_rcu() when the graveyard is empty before waking
unregister_key_type():

kworker (gc)             CPU1 (setperm)           CPU2 (/proc/keys)

                         lookup_user_key()
pass 1:
  set KEY_FLAG_DEAD
  key->perm =3D 0
                         down_write(&key->sem)
                         key->perm =3D perm
                         up_write(&key->sem)
pass 2:
  synchronize_rcu()
                                                  find_ge_key()
                                                  proc_keys_show()
                                                    guard(rcu)()
                                                    key_task_permission()
                                                      /* sees perm !=3D 0 */
pass 3:
  down_write(&key->sem)
  key->type =3D &key_type_dead
  destroy(key)
  memset(payload, KEY_DESTROY)
  up_write(&key->sem)
  wake unregister_key_type()
  /* module unloads */
                                                    key->type->name
                                                    key->type->describe()
                                                      <-- use-after-free

Because proc_keys_show() holds neither key->sem nor key_type_srcu,
key->type->name and the double load in key->type->describe() can touch
unloaded module memory, hit a NULL function pointer if key->type switches to
&key_type_dead between the check and call, or dereference freed or
KEY_DESTROY-poisoned payload pointers in modular callbacks such as
asymmetric_key_describe().

Checking the monotonic KEY_FLAG_DEAD flag inside the RCU (or key_type_srcu)
critical section, and rejecting keyctl_setperm_key() on KEY_FLAG_DEAD keys
under key->sem, would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230163102.1899=
-1-ihopenre@gmail.com?part=3D2
