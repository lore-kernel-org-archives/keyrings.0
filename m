Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637350;
	b=CbadQ1SgBuhiPyCq8CcNk6rzcb3rZ61yiQZyyElXgDOllBTsXqzhMhk5ujZvJMjNXmg+
	 fBT/ZIG+xst87ql7T/3BmKfNQu+bor/QtcwGd+etgUsXSEqL22BA8en050M2C+7MW5tK+
	 djwOyKiRoqWNQodcfr4VF5gfJaO7dAvMxKihlgrEyXTDXTwMwTiu8ydF25Uxp9uuHWl2Y
	 RdTiABl4BvyNmC0wjd2nwi1uh9YiPvPAeyrppJyS960vARPd37P1sbPvjLDdFp0PsXxUy
	 ATuDszEhU5pc12T99Dqmm5/Gyh/QthHRMVAUduOLJZ7CWEUmCTB+x4fXPAY8ZuYOY1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637350;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ePG+OOmjdLnLUBq8V6sYKaQHxN8/ccD5Twmc15qs1UI=;
	b=MmXbBTGR3xUQu9lvmfsZ13kbsfUU1gsIfWvBjGMigtGxptyUZ9hl6HcaF5swCsFA+rlQ
	 8SEgdMRp/g9uqzipKNha0N1DyevTSLlxjcqX3O7b3xYovxXXbkqQY1oKwgty0LkCM8LZn
	 jrKMs5yyouKpT76WlJqKxgUrks+EQkFF4tgi+UmnNvlDjZ1HXP50eaJhaugeN2Kh0aG8N
	 WmHbdgjsbh9P/q0AvEuRt6sOzmk8uANEzhv7xUvdGsLHJsl5evLoBvYP6pJ0XzDRBwDcz
	 jOWqUSSxvKqNUiWMlFap7Dvy2WVkutWbHTqfV7D4f6WcCjs3ZxYA5qoiURO97wlhnhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNCH3x9P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A379606A31F;
	Wed, 30 Dec 2026 13:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNCH3x9P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC3AD1F000DA;
	Wed, 30 Dec 2026 13:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798637350;
	bh=ePG+OOmjdLnLUBq8V6sYKaQHxN8/ccD5Twmc15qs1UI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fNCH3x9Pw4EcCnHyQJEHbzGmap3w8taQTYTWeUYHgHHRWtBIjm8ohJ3SlocYlN+Vu
	 bCTEyJ/1gnReWRNmN+ShbdFmbhLTSYXFZ3hVxicvWNDWXB0RnCJkSTq8KzxuxxWEmz
	 anG3t+SwbBp8eefilWb7K4dF2Y/w2ferLODjzbV3LXDbk8jLl/0a8l1S4k4kxuQ4K6
	 Jn+DVsUYvm7urY72fe17K+rxLNqqv4VOjOBb+2PMA7tgRwBsx+6d3XpxVosIN5/aFK
	 bR2uy0tN7jJrh0w1wr9brfehJ1Hc/bpBbroHE4cGUT05ikv/buTaPLByiX0pAeFyiB
	 uieV/wrYVGXzw==
Message-ID: <sashiko-outbox-292857@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] KEYS: limit the total search work while listing
 /proc/keys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Seong Hyeon" <ihopenre@gmail.com>, dhowells@redhat.com, jarkko@kernel.org
Cc: paul@paul-moore.com, jmorris@namei.org, serge@hallyn.com, keyrings@vger.kernel.org, linux-security-module@vger.kernel.org
In-Reply-To: <20261230131743.1916-3-ihopenre@gmail.com>
References: <20261230131743.1916-1-ihopenre@gmail.com>
 <20261230131743.1916-3-ihopenre@gmail.com>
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
Date: Wed, 30 Dec 2026 13:29:09 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] keys: shared nr_visited in proc_keys_show() hides nested keys
  and breaks seek
- [Low] keys: shared nr_visited in proc_keys_show() leaks cross-user key
  count oracle
- [Low] keys: Fixes tag cites 06ec7be557a1 instead of 927942aabbbe
--

commit 7ddf20dad087e4574ce8202a33862bd564fddfa8
Author: Lee Seong Hyeon <ihopenre@gmail.com>

> KEYS: limit the total search work while listing /proc/keys
>
> For each key that its possessor may view, proc_keys_show() searches the
> keyrings of the reader to find out whether the reader possesses the key.
> This happens with key_serial_lock held. Keys that the reader may not view
> produce no output, so the lock can be held over any number of them.
>
> The limit on a single search does not help much here, because it applies
> to each key separately. With 130 such keys and a large tree of nested
> keyrings, reading /proc/keys still took more than a second in a VM with
> 2 vCPUs, and nobody else can allocate or look up a key during that time.
>
> Share one limit between all searches done under the same key_serial_lock
> section. Once it is used up, only keys linked directly to the thread,
> process or session keyring are still recognised as possessed. The others
> are listed only if the reader may view them without possession.
>
> With this change the same read takes less than 10 ms.
>
> Fixes: 06ec7be557a1 ("[PATCH] keys: restrict contents of /proc/keys to Vi=
ewable keys")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>

[Severity: Low]
Should the Fixes tag cite 927942aabbbe ("KEYS: Make /proc/keys check to
see if a key is possessed before security check") instead of 06ec7be557a1
("[PATCH] keys: restrict contents of /proc/keys to Viewable keys")?

The earlier commit only added a non-possessed key_task_permission() check;
the later one introduced the keyring search under key_serial_lock in
proc_keys_show() that this patch limits.

> diff --git a/security/keys/proc.c b/security/keys/proc.c
> index aea06a74d0fe0..91e793f4c8e22 100644
> --- a/security/keys/proc.c
> +++ b/security/keys/proc.c

[ ... ]

> @@ -113,8 +114,10 @@ static void *proc_keys_start(struct seq_file *p, lof=
f_t *_pos)
>  	__acquires(key_serial_lock)
>  {
>  	key_serial_t pos =3D *_pos;
> +	unsigned int *nr_visited =3D p->private;
>  	struct key *key;
> =20
> +	*nr_visited =3D 0;
>  	spin_lock(&key_serial_lock);
> =20
>  	if (*_pos > INT_MAX)

[ ... ]

> @@ -176,11 +180,14 @@ static int proc_keys_show(struct seq_file *m, void =
*v)
> =20
>  	/* determine if the key is possessed by this process (a test we can
>  	 * skip if the key does not indicate the possessor can view it
> +	 * - key_serial_lock is held over many keys, so they share one limit
>  	 */
>  	if (key->perm & KEY_POS_VIEW) {
> +		ctx.nr_visited =3D *nr_visited;
>  		rcu_read_lock();
>  		skey_ref =3D search_cred_keyrings_rcu(&ctx);
>  		rcu_read_unlock();
> +		*nr_visited =3D ctx.nr_visited;
>  		if (!IS_ERR(skey_ref)) {
>  			key_ref_put(skey_ref);
>  			key_ref =3D make_key_ref(key, 1);

[Severity: Medium]
Can sharing *nr_visited across a proc_keys_start()..proc_keys_stop()
section silently hide legitimately possessed nested keys and break
lseek()/pread() consistency?

key_create_or_update() sets KEY_POS_VIEW by default, so other users'
unviewable keys still run search_cred_keyrings_rcu() and charge
*nr_visited.  Since they produce no output, seq_read_iter() stays in the
same start()..stop() section without resetting the counter.

Once *nr_visited hits KEYRING_SEARCH_MAX_VISITS (262,144),
search_keyring_tree() returns -ELOOP on child keyrings and
proc_keys_show() ignores it, silently omitting later possessed nested
keys that are only viewable via KEY_POS_VIEW.

Resetting *nr_visited only in proc_keys_start() also makes key visibility
depend on read() buffer sizes.  In particular, traverse() scans from
offset 0 in a single start()..stop() section, so lseek() or pread() can
omit keys that sequential reads emitted and shift file offsets.

[Severity: Low]
Does charging other users' unviewable keys to *nr_visited turn /proc/keys
into a cross-user key count oracle?

An unprivileged user can link a nested keyring graph (without view bits)
of K visits per search and a depth-1 canary key with only KEY_POS_VIEW
set.  Each lower-serial unviewable KEY_POS_VIEW key owned by another user
or root then adds K to *nr_visited before the canary is reached.

By varying K and checking whether the canary appears in /proc/keys, the
user can count other users' and root's KEY_POS_VIEW keys below the
canary's serial number, undermining the covert-channel protection of
random serial assignment in key_alloc_serial().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230131743.1916=
-1-ihopenre@gmail.com?part=3D2
