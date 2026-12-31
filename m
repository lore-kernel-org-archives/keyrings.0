Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687968;
	b=y04N+u5O40z0gEt9T3a3QLLzUGot/QMAAYI2BZSfvPAyDyEbKNlU9oXeEGb4VCubpMLI
	 cy7bCNMMuwLIuF4a2V6dtoBBziqJzerIMM/g9LeWHMVz4eZ3DAlYDCmIUormCgunVu1Jg
	 SsJjxgnOrYf8kOMUuvnBew0PmldnzvLJk/J+47Bte6enUgqlmbN/pDUPBGrf9Wm0IWs0D
	 UvVoLR7W4V9OaX+bfpEkgHi4wH8+YN1ePekry3RGIm9Yh42QHWfpLDL60w5h/9z/54Rwp
	 6lqhOzPNRg/BOIL+NSpHXf9KjNRnk7LJyx48Z6FvNcUIRcJ2M5mCmt6uQlO5VN63plA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687968;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hF/dhDOzCS5P4IfzQkCc28it/2uGyvB5UaboQ4ad4tU=;
	b=tHhxJSciv6okBXZzmnM5bkmRg6Yzsf2Bj9R7lufse7ovVxkHeKq7fmiA1DpQPE0t3Q7S
	 PZlp2Yf0n0FDwpWpEWaOHMsWpboLxbhga3Rz+JFlpvLLpCg+9+Sr+mpnbH30/Sk2xN0ei
	 2taX9Sls7BDL3psMIUuEjU2DW9YfopjDqNpAFG6Krb6GHF0kwD5xpP7zRBxh7MRiVYGgo
	 vAZnoiVl0fb7ABsqA5k/CbljvGxCduY2oxpxtm9QQEoeVd8NJ2NMNIJRr0rUpVsvYFBZM
	 5kcO3Mz1cozTJ/WPm5GkM9E6xEptUCowz2pKGy7DNRtpttoWd6TWDrYjyvYsiHXYXsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuChy59k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B15606A31F;
	Thu, 31 Dec 2026 03:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuChy59k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28A331F000DA;
	Thu, 31 Dec 2026 03:32:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798687968;
	bh=hF/dhDOzCS5P4IfzQkCc28it/2uGyvB5UaboQ4ad4tU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CuChy59kwO1fjBKfs6CeXXq8F1oFc9yrnjQd+5BGGeAyeXwMgpBC8bxaAdjrRQmPE
	 qqnw4XiE8I8DOoKsmeH/1cm0qZsfZCZclpOJDco0ycZoK/il+d6Ttp27VhKd9X2kYL
	 VWeRWB7XWSN2q39u//ZUpiopa83ZR01nCrhEHbSE1LbyGDMCLkMDqQVsdAKJYnWfFS
	 A5U9zvGKRN1yoa0ReoifvaKw7eqe8mpoIcnzK7PYei85QU9lmQAucLbVlkiP7feGfw
	 d5O03ECKnfM4rfsz/Vy2cqyZ85WoKm7pM6aDzY6FOhaBT5/dWw00Ll/z+Zr1jykMsg
	 jbfJ22f6U9svA==
Message-ID: <sashiko-outbox-293540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] KEYS: Cache repeated searches by keyring and depth
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-security-module@vger.kernel.org, "David Howells" <dhowells@redhat.com>, "James
 Morris" <jmorris@namei.org>, "Lee Seong Hyeon" <ihopenre@gmail.com>, "Paul
 Moore" <paul@paul-moore.com>, "Serge E. Hallyn" <serge@hallyn.com>
In-Reply-To: <20261231031959.943157-2-jarkko@kernel.org>
References: <20261231031959.943157-1-jarkko@kernel.org>
 <20261231031959.943157-2-jarkko@kernel.org>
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
Date: Thu, 31 Dec 2026 03:32:47 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] keys: unaccounted XArray slab blowup and RCU flood in
  search_nested_keyrings()
- [Medium] keys: guaranteed-miss xa_load() on leaf/depth-6 rings in
  search_keyring_tree()
- [Medium] keys: callers ignore -ENOMEM from keyring search helpers
- [Medium] keys: early -ENOMEM abort conflates OOM with ENOMEM-rejected
  keys
--

commit e0980c96d15c7565fccfe6ee6e73e697929ed2a4
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: Cache repeated searches by keyring and depth

This commit caches unsuccessful subtree searches in search_keyring_tree()
using a stack-local XArray keyed by keyring pointer and depth after 1024
visits, and propagates -ENOMEM from xa_store() through
search_cred_keyrings_rcu() and search_process_keyrings_rcu().

> diff --git a/security/keys/keyring.c b/security/keys/keyring.c
> index 5080047ae4d71..592361a9c5ced 100644
> --- a/security/keys/keyring.c
> +++ b/security/keys/keyring.c

[ ... ]

> @@ -624,28 +625,73 @@ static int search_keyring(struct key *keyring, stru=
ct keyring_search_context *ct
>  	return keyring_iterate(keyring, ctx->iterator, ctx);
>  }
> =20
> +/* Number of keyrings to visit before recording completed subtrees. */
> +#define KEYRING_SEARCH_UNTRACKED 1024
> +
> +/* Record the last error (or zero) for each unsuccessful subtree search.=
 */
> +struct keyring_subtree_cache {
> +	struct xarray done;
> +	unsigned int visits;
> +};
> +
> +static unsigned long keyring_cache_index(const struct key *keyring, int =
depth)
> +{
> +	BUILD_BUG_ON(sizeof(struct key) <=3D KEYRING_SEARCH_MAX_DEPTH);
> +
> +	return (unsigned long)keyring + depth;
> +}
> +
> +static int keyring_cache_store(struct keyring_subtree_cache *cache,
> +			       const struct key *keyring, int depth,
> +			       key_ref_t result)
> +{
> +	return xa_err(xa_store(&cache->done, keyring_cache_index(keyring, depth=
),
> +			       xa_mk_value(-PTR_ERR(result)),
> +			       GFP_NOWAIT | __GFP_NOWARN));
> +}

[Severity: High]
Can using raw kernel pointers as keys in an unaccounted XArray cause slab
exhaustion and RCU callback flooding?

On 64-bit kernels, bit 63 of (unsigned long)keyring is set, so xas_expand()
immediately grows the XArray to 11 levels on the first store.  Because
struct key is cacheline-aligned and larger than XA_CHUNK_SIZE (64), no two
keyrings share a leaf xa_node, forcing a 576-byte leaf node per keyring
plus internal nodes and 11-level walks.

search_nested_keyrings() initializes cache.done with xa_init() without
XA_FLAGS_ACCOUNT, and radix_tree_node_cachep lacks SLAB_ACCOUNT, so these
unbounded GFP_NOWAIT allocations bypass both memcg accounting and key
quotas.  On teardown, xa_destroy() disables local IRQs across the walk and
defers every node free via call_rcu() even though cache.done is stack-local.

An unprivileged user within default key quotas can build a depth-6 keyring
DAG exceeding 1024 visits and loop on /proc/keys or keyctl(KEYCTL_SEARCH),
accumulating unaccounted slab memory and RCU backlogs faster than grace
periods complete and exhausting GFP_NOWAIT reserves.

[ ... ]

> +	if (cache->visits < KEYRING_SEARCH_UNTRACKED) {
> +		cache->visits++;
> +	} else {
> +		entry =3D xa_load(&cache->done, keyring_cache_index(keyring, depth));
> +		if (entry) {
> +			if (xa_to_value(entry))
> +				ctx->result =3D ERR_PTR(-(long)xa_to_value(entry));
> +			return 0;
> +		}
> +
> +		tracked =3D true;
> +		prev =3D ctx->result;
> +		ctx->result =3D NULL;
> +	}

[Severity: Medium]
Does this perform a guaranteed-miss xa_load() on every leaf and max-depth
keyring in KEYRING_SEARCH_LOOKUP_DIRECT mode?

In direct lookup mode, keyring_cache_store() is only called when nested is
true, which never happens for leaf keyrings or at depth >=3D
KEYRING_SEARCH_MAX_DEPTH.  On wide hierarchies exceeding 1024 visits, every
leaf or max-depth visit pays for a multi-level xa_load() walk on top of the
O(1) search_keyring() lookup without ever being cached.

[ ... ]

> diff --git a/security/keys/process_keys.c b/security/keys/process_keys.c
> index c878a5f8d47ca..549882225e27a 100644
> --- a/security/keys/process_keys.c
> +++ b/security/keys/process_keys.c

[ ... ]

> @@ -433,6 +433,8 @@ key_ref_t search_cred_keyrings_rcu(struct keyring_sea=
rch_context *ctx)
>  		case -ENOKEY: /* negative key */
>  			ret =3D key_ref;
>  			break;
> +		case -ENOMEM:
> +			goto found;
>  		default:
>  			err =3D key_ref;
>  			break;

[Severity: Medium]
Does aborting immediately on -ENOMEM conflate a cache allocation failure
with a negative key rejected with ENOMEM?

keyctl_reject_key() allows userspace to negatively instantiate a key with
ENOMEM, and keyring_search_iterator() stores ERR_PTR(-ENOMEM) in
ctx->result.  Previously that fell into the default arm so later credential
keyrings and rka->cred in search_process_keyrings_rcu() were still searched.

With this regression, an ENOMEM-rejected key in an earlier keyring aborts
the search, hiding valid keys in subsequent keyrings and breaking the
documented success > -ENOKEY > -EAGAIN > other error precedence.  Tracking
cache OOM via a separate flag in ctx would distinguish the two cases.

[ ... ]

> @@ -527,7 +535,7 @@ key_ref_t search_process_keyrings_rcu(struct keyring_=
search_context *ctx)
>  	key_ref_t key_ref, ret =3D ERR_PTR(-EACCES), err;
> =20
>  	key_ref =3D search_cred_keyrings_rcu(ctx);
> -	if (!IS_ERR(key_ref))
> +	if (!IS_ERR(key_ref) || key_ref =3D=3D ERR_PTR(-ENOMEM))
>  		goto found;
>  	err =3D key_ref;

[Severity: Medium]
Are callers of search_process_keyrings_rcu() and search_cred_keyrings_rcu()
prepared to handle the new -ENOMEM return?

lookup_user_key(), proc_keys_show(), and construct_alloc_key() only check
if (!IS_ERR(...)) and treat -ENOMEM as key absence.  Under transient memory
pressure, lookup_user_key() drops possession and can return a false
-EACCES, proc_keys_show() silently omits possessed keys from /proc/keys,
and construct_alloc_key() links a new uninstantiated key and triggers a
redundant /sbin/request-key upcall.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231031959.9431=
57-1-jarkko@kernel.org?part=3D1
