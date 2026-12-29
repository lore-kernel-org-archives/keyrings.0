Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563652;
	b=vXiIn2YsmXOEr5Uw5jEDYiMTjvPtBA/+EJBr3jap6peipE0GuqSKjtmPiADYYp/3AVPk
	 bwEpSEE2rUT0AzMBWgUJmpwGPCgJ9MMIaq27xEIz9/5HjLPu/dR7ODGbFnRNBHc2XxXcg
	 RlaY5PfHoOqstwjFPaOCQxQ7B5kRPjZPhC2Ho3Es0sJBUMQy1TkXLcObQpgux9r04GxV9
	 4HE3b/P0qOUjsekSW6ljxFijW9jAWQx2hCcRKlIiNlhypnRDjFNa1Eg0rauzghvwnAq5z
	 qrQgZUuCQqwbgDiENdIXZi1fpYER+nwZBHKTLo5QQTbmzXjSmRORP2VqsmUYI5vil2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563652;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dH7edYAovRLzFdgVE0JyGfDd+5lSEwp3WR11xBaKuAQ=;
	b=Cq/Eub+BqLli9qKSvI7F9dxqvEQI4kFMT4KCYXB6MGty3/4F7JMVsFPBuPg9I9CJs0Sz
	 enYen1HKPns1m9Poba/uMgI7BYmYsGKKzTdcVXebmqtMcVdFhf5kTwY4yPLPruP/4bp4f
	 +8pyy4J/DvtI+aeV24IYi1dAjiBUAJUNYo94K/MDW3fctQuI3c0dluIoqi5QYmlD/4pV8
	 J8p1AJAeWbk4+3luvXZyvHuRz8x2olv8U91NAmB0plfOqpxeKlDD++EZfh0k1kE4VFcvX
	 w2Bl7IjoPdhBCmx3WMdUfmLx2/NFLhbKG1ZYKCQ2P/obAi1EZrMGjWzukYTvh3NGLxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZkF+KZ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D51606A31F;
	Tue, 29 Dec 2026 17:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZkF+KZ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97F9D1F000D9;
	Tue, 29 Dec 2026 17:00:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563652;
	bh=dH7edYAovRLzFdgVE0JyGfDd+5lSEwp3WR11xBaKuAQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TZkF+KZ0ihCrrLS/iXWLpBnxk8QS6NV+KNeqICbbN4JBBdByuhFhW4whi61IVIbGb
	 Dq2Yhe4ZGLcels4Zhoev70PSnR3iYAnP7vDAPx3O8guaeR8JLVaOvzPlLcDcHM+VCl
	 ZCQobpqSLQyoU+aMruX+SpF47rRQq1G0uGVYkCBxw5alG5/ajWBPFTqmMlwYpOWZZ+
	 eI7vyEW8xUwnsvYd8rt9T0GVVJ9NwsDtBxS/4VrG7hrBks9xRNkbFS1AuoWwfgr9ML
	 1ln7Lv82P+ziCt+0suScqvUIrjcig4SLJSA9mtQph0sRjFkdMRGxAJFTSnDi9OhwrH
	 fVbj13yma8wrg==
Message-ID: <sashiko-outbox-291864@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KEYS: bound the number of keyrings visited by a nested
 search
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Seong Hyeon" <ihopenre@gmail.com>, dhowells@redhat.com, jarkko@kernel.org
Cc: paul@paul-moore.com, jmorris@namei.org, serge@hallyn.com, keyrings@vger.kernel.org, linux-security-module@vger.kernel.org
In-Reply-To: <20261229164916.46379-1-ihopenre@gmail.com>
References: <20261229164916.46379-1-ihopenre@gmail.com>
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
Date: Tue, 29 Dec 2026 17:00:51 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] keys: search_keyring_tree() visit limit bypassed by uncounted
  walks
- [High] keys: per-search nr_visited reset allows /proc/keys spinlock
  stalls
- [Medium] keys: search_keyring_tree() -ELOOP masked by -EAGAIN in cred
  search
- [Medium] keys: keyring_detect_cycle() allows valid links to hide keys
  at search
--

commit f3151508cbb1b575e7a02b065b21fae981c3009a
Author: Lee Seong Hyeon <ihopenre@gmail.com>

KEYS: bound the number of keyrings visited by a nested search

This commit adds a per-search visit counter to struct keyring_search_context
and aborts search_keyring_tree() with -ELOOP once more than 2^18 keyrings
have been visited.

> diff --git a/security/keys/keyring.c b/security/keys/keyring.c
> index 5080047ae4d71..092280854914f 100644
> --- a/security/keys/keyring.c
> +++ b/security/keys/keyring.c
> @@ -31,6 +31,12 @@
>   */
>  #define KEYRING_SEARCH_MAX_DEPTH 6
> =20
> +/*
> + * A keyring can be reached through many paths, so the depth limit alone=
 does
> + * not bound the search.  Bound the number of keyrings visited as well.
> + */
> +#define KEYRING_SEARCH_MAX_VISITS (1U << 18)
> +

[Severity: Medium]
Can valid key_link() calls now hide previously linked keys at search time?

keyring_detect_cycle(A, B) only walks child keyring B during key_link(A, B),
so linking B succeeds even when the combined DAG under A exceeds
KEYRING_SEARCH_MAX_VISITS.  Because __key_link() prepends newly linked
keyrings to index->list via list_add_rcu(), linking such DAG branches pushes
previously linked keyrings past the 2^18 cutoff.

Subsequent searches then abort with -ELOOP before reaching those keys.  In
lookup_user_key(), an -ELOOP from search_process_keyrings_rcu() is treated
as not possessed, causing possessor-only (KEY_POS_*) keys to fail with
-EACCES even though every key_link() succeeded.

[ ... ]

> @@ -638,6 +644,11 @@ static int search_keyring_tree(struct key *keyring,
>  			      (1 << KEY_FLAG_REVOKED)))
>  		return 0;
> =20
> +	if (++ctx->nr_visited > KEYRING_SEARCH_MAX_VISITS) {
> +		ctx->result =3D ERR_PTR(-ELOOP);
> +		return -ELOOP;
> +	}
> +
>  	if (search_keyring(keyring, ctx))
>  		goto found;

[Severity: High]
Can uncounted walks in search_keyring_tree() still bypass the visit limit?

Invalidated and revoked child keyrings return 0 before ctx->nr_visited is
incremented.  Since key_task_permission() does not check KEY_FLAG_REVOKED
and revoked keys stay linked until key_gc_delay, a depth-5 hub can recurse
into every revoked child without charging the budget, including inside
keyring_detect_cycle() while holding the global keyring_serialise_link_lock
mutex.

Two other inner-loop paths are also uncounted: child keyrings that fail
key_task_permission() skip recursion via continue without incrementing
ctx->nr_visited, and KEYRING_SEARCH_LOOKUP_ITERATE searches (such as
KEYCTL_SEARCH on asymmetric keys with id:/ex:/dn:) linearly walk all links
in keyring_iterate() from search_keyring().

Within the default 200-key / 20 KB quota, an unprivileged user can link ~139
revoked or non-searchable keyrings into depth-5 hubs to force tens of
millions of uncounted iterations per search, still triggering multi-second
RCU stalls, soft lockups, and global keyring_serialise_link_lock stalls.

[Severity: Medium]
Should the visit limit check KEYRING_SEARCH_DETECT_TOO_DEEP before returning
-ELOOP, or update callers that do not expect -ELOOP on normal searches?

Unlike the depth check below, this unconditionally sets ctx->result to
ERR_PTR(-ELOOP).  In search_cred_keyrings_rcu(), -ELOOP falls into the
default branch (err =3D key_ref) and does not stop the search, so
key_ref =3D ret ? ret : err silently discards -ELOOP whenever an empty
searchable thread or process keyring returned -EAGAIN.

In search_process_keyrings_rcu(), the precedence reverses depending on
whether -ELOOP came from current_cred() or rka->cred.  Downstream in
request_key_and_link(), unmasked -ELOOP aborts without an upcall and leaks
an undocumented -ELOOP to KEYCTL_SEARCH/request_key(), whereas masking it
to -EAGAIN causes construct_alloc_key() to re-run the search under
key_construction_mutex and allocate a duplicate key.

[ ... ]

> @@ -717,6 +728,7 @@ static bool search_nested_keyrings(struct key *keyrin=
g,
>  	}
> =20
>  	ctx->skipped_ret =3D 0;
> +	ctx->nr_visited =3D 0;
> =20
>  	if (search_keyring_tree(keyring, ctx, 0) <=3D 0) {

[Severity: High]
Does resetting ctx->nr_visited here allow /proc/keys readers to stall on
key_serial_lock?

Because search_nested_keyrings() grants a fresh 2^18 budget on every call
and search_cred_keyrings_rcu() does not stop on -ELOOP, each
search_cred_keyrings_rcu() call can perform up to 3 * 2^18 visits (and
search_process_keyrings_rcu() up to 6 * 2^18) inside a single
rcu_read_lock().

When an unprivileged user reads world-readable /proc/keys, proc_keys_start()
acquires the global key_serial_lock spinlock and proc_keys_show() calls
search_cred_keyrings_rcu() for every key with KEY_POS_VIEW.  When possession
fails and KEY_NEED_VIEW is denied, proc_keys_show() returns 0 with empty
output, so seq_read_iter() keeps advancing through key_serial_tree without
calling proc_keys_stop() to release key_serial_lock.

Within the default 200-key quota, attaching a ~60-keyring DAG to thread,
process, and session keyrings alongside ~140 KEY_POS_VIEW-only keys forces
over 100 million counted visits in one non-preemptible key_serial_lock hold,
blocking key_alloc(), key_lookup(), and key_gc() system-wide.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229164916.4637=
9-1-ihopenre@gmail.com?part=3D1
