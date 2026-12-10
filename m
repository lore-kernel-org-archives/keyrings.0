Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867433;
	b=bOInNI4pybCsncLKVs3JatAvhMC/ENm4stwUtFNiPReJ7tPdQW+fIe4pio2Hs9szA6Hs
	 g3q/6gZmSW1OxaqicbMIcP0/eEk/ED9qfUhD132ReSMA5htf4tyBYwbuYORHCYd1lieTF
	 34eB/si1wb0WoNpUyGGchVCCicuQUadzmfAMxJBHf1qRNOFlmOY3MLA13VBjJkkbGZnkH
	 Be1m4POx2VG1gQNmzObZzGBrGwSVmXKcbbi/NPGb0P+mZ4TJD8iP3bzaaeO91Z9GJ33bA
	 l61huRiCkNxYnfuBFeeJS5w7eMAs0iBgqQQY42w/LKBtiuhTHJgYlKE893X/CWLbjcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867433;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t3oTJd+4uQWxWkeoZhJdMALnrC5ibV3ND0zvHnZfnQs=;
	b=U6hkt/QYVNCPoL/EmH0+jnrX6di2vnfnaqoMpbY3lzOg9m7Uu59N8Ft8sMz06c1s9nnY
	 NJfL4nVZ/N0YCRseobT5rihbBXlgZdghrsl6DOFadv1EIBQtwVuMy3z4ZToP7O1FVS6rl
	 ioWBsKLWCQwmu+/acdrqKl4fErLGvJyO7SytszfD223WoMoYafkdkho4BQdQawjo+lwiV
	 up6YN07YgSxWtGzW3O9Lzzu1XvB8tpXRVUpO1MVQLBtHzRN3B0e57CdzzA9U5FSQcChwg
	 jfva9/57yZNx/CFsVOv7Nk0V7njsVvyTYTpD5BsRmJS5MPGJpBx4UtBRc6XlRFDevfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBrF5PPq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8695606A32D;
	Thu, 10 Dec 2026 01:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBrF5PPq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 340041F0092B;
	Thu, 10 Dec 2026 01:50:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796867433;
	bh=t3oTJd+4uQWxWkeoZhJdMALnrC5ibV3ND0zvHnZfnQs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oBrF5PPqLdr1NaVSgkCco8GQR1YOvlZ47kyQwhHPqjS3YLsfGLlUZLSjeGWn4qZfy
	 ggsQzmVueNhUQyH2q6BQvYhMCP7iEoHg3BZvVo3iuHT0fK64088xnpIhWIQSR50psG
	 1t5JwLDlwQbZuayBKb+ICKZiIxrC3sKngGXd0A9xKF4CrycRWHvMES2kmcgObHmOpE
	 ZYUQu1gfAFsQPn2NGE0wlIDF0ieUfxmb3+v+2FK+PythKbJpW+NDWDtk2jp6qNzEsh
	 OPQXGRhHesossJTv1Ptr3wCjh9fB0q3rdL6p7Ki0e9POJNUNq/IZ1L+L1R6V/bIfTM
	 O24jwJzO4y5xg==
Message-ID: <sashiko-outbox-259970@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] keys: Check keyring restrictions for request links
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Burton" <jamesburton@meta.com>, dhowells@redhat.com, jarkko@kernel.org
Cc: keyrings@vger.kernel.org, linux-security-module@vger.kernel.org
In-Reply-To: <20261210013046.3454551-2-jamesburton@meta.com>
References: <20261210013046.3454551-1-jamesburton@meta.com>
 <20261210013046.3454551-2-jamesburton@meta.com>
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
Date: Thu, 10 Dec 2026 01:50:32 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] keys: construct_alloc_key() checks restriction on
  uninstantiated key
- [Medium] keys: construct_alloc_key() races with instantiation during
  restriction check
- [Medium] keys: possible deadlock checking keyring restriction under
  user->cons_lock
--

commit f7595dc991c26ef583836beb321168eb83ca4adb
Author: James Burton <jamesburton@meta.com>

keys: Check keyring restrictions for request links

This commit exports __key_link_check_restriction() and calls it in
construct_alloc_key() before linking either a newly allocated construction
key or an existing key found during the construction lookup.

> diff --git a/security/keys/request_key.c b/security/keys/request_key.c
> index fa2bb9f2f5381..09c48aec57c14 100644
> --- a/security/keys/request_key.c
> +++ b/security/keys/request_key.c
> @@ -428,7 +428,11 @@ static int construct_alloc_key(struct keyring_search=
_context *ctx,
>  		ret =3D __key_link_begin(dest_keyring, &key->index_key, &edit);
>  		if (ret < 0)
>  			goto link_alloc_failed;
> -		__key_link(dest_keyring, key, &edit);
> +		ret =3D __key_link_check_restriction(dest_keyring, key);
> +		if (ret =3D=3D 0)
> +			__key_link(dest_keyring, key, &edit);
> +		if (ret < 0)
> +			goto link_alloc_failed;
>  	}
> =20
>  	mutex_unlock(&key_construction_mutex);

[Severity: High]
Is it valid to call __key_link_check_restriction() on a freshly allocated
key whose payload is still all zeroes?

Restriction callbacks expect a preparsed or instantiated payload, and
type-only callbacks like restrict_link_for_blacklist() return 0 without
checking key state.  Under CONFIG_SYSTEM_BLACKLIST_AUTH_UPDATE, uid 0
calling request_key() for an existing blacklist hash passes this check.

__key_link() then overwrites the KEY_FLAG_KEEP entry in .blacklist with the
uninstantiated key.  When the upcall fails, key_negate_and_link() is called
with a NULL keyring, bypassing key_reject_and_link()'s restrict_link check
so a negative key remains and is_hash_blacklisted() stops rejecting it.

Payload-inspecting callbacks like restrict_link_by_signature() also see a
NULL payload here and fail with -ENOPKG.  Consistent with
key_reject_and_link(), pre-linking an uninstantiated key into a restricted
keyring should return -EPERM or be deferred until key_instantiate_and_link(=
).

> @@ -449,7 +453,9 @@ static int construct_alloc_key(struct keyring_search_=
context *ctx,
>  		ret =3D __key_link_begin(dest_keyring, &key->index_key, &edit);
>  		if (ret < 0)
>  			goto link_alloc_failed_unlocked;
> -		ret =3D __key_link_check_live_key(dest_keyring, key);
> +		ret =3D __key_link_check_restriction(dest_keyring, key);
> +		if (ret =3D=3D 0)
> +			ret =3D __key_link_check_live_key(dest_keyring, key);
>  		if (ret =3D=3D 0)
>  			__key_link(dest_keyring, key, &edit);
>  		__key_link_end(dest_keyring, &key->index_key, edit);

[Severity: Medium]
Can __key_link_check_restriction() race here with concurrent instantiation
of the key returned by search_process_keyrings_rcu()?

keyring_search_iterator() skips negative keys but still returns keys in
KEY_IS_UNINSTANTIATED state.  After releasing key_construction_mutex,
construct_alloc_key() checks the restriction without waiting for
construction or reading key->state with acquire ordering:

CPU0                                  CPU1
construct_alloc_key()
  search_process_keyrings_rcu()
  mutex_unlock(&key_construction_mutex)
                                      __key_instantiate_and_link()
                                        mutex_lock(&key_construction_mutex)
                                        generic_key_instantiate()
                                          key->payload.data[3] =3D ...
  __key_link_check_restriction()
    restrict_link_by_signature()
      sig =3D payload->data[asym_auth]  <-- data race / torn read
                                        mark_key_instantiated()

On weakly ordered architectures, reading payload->data[asym_auth] without
pairing smp_load_acquire(&key->state) against mark_key_instantiated() can
observe a non-NULL pointer before its fields are visible.  On all
architectures, racing with instantiation can cause spurious -ENOPKG errors.

Waiting for construction or checking key_read_state(key) before evaluating
the restriction, as lookup_user_key() does for keyctl_keyring_link(), would
avoid the race.

[Severity: Medium]
Could calling __key_link_check_restriction() while holding user->cons_lock
deadlock when signature verification loads a crypto module?

If a uid 0 request_key() call hits key_already_present with an instantiated
non-self-signed asymmetric key, restrict_link_by_signature() can call
request_module() via public_key_verify_signature() -> crypto_alloc_sig()
while root_key_user.cons_lock is held:

Task A (uid 0)                      modprobe (uid 0 usermodehelper)
construct_alloc_key()
  mutex_lock(&user->cons_lock)
  __key_link_check_restriction()
    public_key_verify_signature()
      request_module()
        (waits for modprobe)
                                    nfs_idmap_request_key()
                                      construct_alloc_key()
                                        mutex_lock(&user->cons_lock)
                                          <-- deadlock

Any uid 0 request_key() construction triggered while running /sbin/modprobe
or accessing /lib/modules (such as NFSv4 idmap on an NFSv4 root or module
tree) blocks on root_key_user.cons_lock, stalling all uid 0 constructions
until Task A is killed.

Releasing dest_keyring->sem and user->cons_lock before linking via
key_link(dest_keyring, key) would avoid holding user->cons_lock across the
restriction check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210013046.3454=
551-1-jamesburton@meta.com?part=3D1
