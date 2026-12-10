Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919286;
	b=xWO+RKrLits2JOsLujzHMtxdqHDDF5LyS/F0VfAQnXEx8UDSdOBXZt2BRk4eUJgv6wad
	 0WrfqTFNK2z6FDvabbz1lphvej6XFlg0wYfnub3hTkieCYfTtXiJ7QLhFu5x2ceBQLrcY
	 2miujgETYf5oQq36elLYqE9o68nVMcj0jzJPBCMfmciz1RLJO3z/3ijQ+IUspMMpTbJmU
	 xhjTQ66CBtwvS2UrKMNQj/NN88trLwffCRgyK/KxsB2tH67RkGeFZv9S7wj5Pg4kWvaUW
	 BV0ZOiYfpEnyNadK+w5uWXGKsF7W83vOGvejNpZd4/Z9vKZA/PEcWdi6rRwBIrA88HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919286;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vmGjY/bgb33WH7LX2gTNcyQ9lwV2jW3V98NU/Hz7lQU=;
	b=gD8PtgR19wbuWzYPiVUcIk1CtURkwLNpQVLE8b67PBjuSvixIXOOgwE392KROzbQ/xrd
	 8oZElYIRMS9fZUtvwbhfp/Jog3SAmgnfrTF45j8UyW7KROxKjGo2q+6zY0kEaI5654s4k
	 aJD6nz3IueK3Wk/VVBtbO2CR+I6A84ftIkJlTR97ImAu0hKRhMSoLoOoMYqu62tmKDknH
	 F7/wccF9KzW5thCB0bhjK/N/C0E34nfcaVURxl5lgKA7t7jPjZbynSotwT+8mXvFvBynj
	 CB4pxBabjRXXPq58/RdC+2h6sLXrN7RMgthSFbPdL+daoo9lB5gFlT69DjVluUmxiaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRSPOtUY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9AA5606A680;
	Thu, 10 Dec 2026 16:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRSPOtUY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 125951F0092B;
	Thu, 10 Dec 2026 16:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919286;
	bh=vmGjY/bgb33WH7LX2gTNcyQ9lwV2jW3V98NU/Hz7lQU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aRSPOtUY1QeE39/ST7fvc7wwTTP3Hh575B8jHXiTP1MEPXNMl49hQHmqjrKLQ7yDW
	 2S/4qecNehIjSQE+IPWlRsKm5JT6IaDQIwmsyynywYEsB30IGGHS+TGh0d26ygH6jm
	 g45vDJjqgsSx31t4M9dLuzQ3Isu9ngAusoeo5pMdRM1mAjLQ/oKMPbsLlLD7DgEIt+
	 5Hj2Nh2Y3KHmqHID20gFXyQFt/p54KbmH8otaqz+J5lRPRiIsNkwc0d6BrOWABQutS
	 VXfpajLaTAxt+ss5+XWp22iCIGfWWu4EsRBIDEN06rJFY5WrIf9f1GVC2vJnul1tTi
	 tBA1ZL6gqJx+g==
Message-ID: <sashiko-outbox-261571@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] keys: Check keyring restrictions for request
 links
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Burton" <jamesburton@meta.com>, dhowells@redhat.com, jarkko@kernel.org
Cc: keyrings@vger.kernel.org, linux-security-module@vger.kernel.org
In-Reply-To: <20261210155852.2962043-2-jamesburton@meta.com>
References: <20261210155852.2962043-1-jamesburton@meta.com>
 <20261210155852.2962043-2-jamesburton@meta.com>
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
Date: Thu, 10 Dec 2026 16:14:45 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] keys: construct_alloc_key() drops restricted link when upcall
  uses ringid 0
- [High] keys: uninterruptible wait_for_key_construction() causes
  D-state deadlock
- [High] keys: construct_alloc_key() -EINPROGRESS collision causes NULL
  dereference
- [Medium] keys: unlocked restrict_link check in request_key_and_link()
  TOCTOU race
- [Medium] keys: skipping pre-link on restricted keyrings breaks request
  coalescing
--

commit 42f03a161ddd2337ddcc45b999b292e4e755f51d
Author: James Burton <jamesburton@meta.com>

keys: Check keyring restrictions for request links

This commit defers linking a newly constructed key into a restricted
destination keyring until instantiation, and waits for an already
in-progress construction before calling key_link() when the destination
keyring is restricted.

> diff --git a/security/keys/request_key.c b/security/keys/request_key.c
> index 22cd66a44da56..3e3c4e79ca1dd 100644
> --- a/security/keys/request_key.c
> +++ b/security/keys/request_key.c

[ ... ]

> @@ -404,6 +405,10 @@ static int construct_alloc_key(struct keyring_search=
_context *ctx,
>  		ret =3D __key_link_lock(dest_keyring, &key->index_key);
>  		if (ret < 0)
>  			goto link_lock_failed;
> +		if (dest_keyring->restrict_link) {
> +			link_on_instantiation =3D true;
> +			__key_link_end(dest_keyring, &key->index_key, NULL);
> +		}
>  	}

[Severity: High]
Does skipping the pre-link break request_key(2) when the upcall instantiates
with ringid 0?

get_instantiation_keyring() only maps negative KEY_SPEC_*_KEYRING constants
to rka->dest_keyring; a ringid of 0 leaves the destination keyring NULL (and
a positive serial resolves that keyring directly).  construct_key_and_link()
then returns the key without linking it into dest_keyring.

Valid keys are never linked into dest_keyring, and with ringid 0
SYSCALL_DEFINE4(request_key) drops the sole remaining reference in
key_put(key) right after capturing key->serial, scheduling the key for
immediate garbage collection while returning its serial to userspace.
Disallowed keys also cause request_key(2) to return success instead of the
restriction error.

[ ... ]

> @@ -424,7 +429,7 @@ static int construct_alloc_key(struct keyring_search_=
context *ctx,
>  	if (!IS_ERR(key_ref))
>  		goto key_already_present;
> =20
> -	if (dest_keyring) {
> +	if (dest_keyring && !link_on_instantiation) {
>  		ret =3D __key_link_begin(dest_keyring, &key->index_key, &edit);
>  		if (ret < 0)
>  			goto link_alloc_failed;

[Severity: Medium]
Does skipping the pre-link here remove request coalescing for restricted
keyrings?

Pre-linking the under-construction key is the only mechanism that makes an
in-flight construction visible to concurrent search_process_keyrings_rcu()
lookups.  When multiple threads miss on the same key for a restricted
destination keyring, every miss now enters construct_key(), spawns a
duplicate /sbin/request-key upcall, runs restrict_link->check() redundantly,
and discards the extra keys.

[ ... ]

> @@ -457,6 +462,16 @@ static int construct_alloc_key(struct keyring_search=
_context *ctx,
>  			goto link_check_failed;
>  	}
>  	mutex_unlock(&user->cons_lock);
> +	if (link_on_instantiation) {
> +		ret =3D wait_for_key_construction(key, false);

[Severity: High]
Can this uninterruptible wait (and the matching one in request_key_and_link=
()
below) leave request_key(2) callers stuck in D-state or deadlocked?

SYSCALL_DEFINE4(request_key) is the only caller that passes a non-NULL
dest_keyring, and it intentionally waits interruptibly.  Passing false puts
userspace callers into TASK_UNINTERRUPTIBLE while waiting on a userspace
upcall, so even SIGKILL cannot wake them.

Worse, an upcall helper that assumes authority and calls request_key(2) for
the same key into a restricted keyring deadlocks permanently:

Requestor                          Upcall helper
request_key()
  construct_alloc_key()
    pre-links key (unrestricted)
  call_sbin_request_key()
    call_usermodehelper_keys()
                                   assumes authority
                                   request_key() (restricted dest)
                                     search_process_keyrings_rcu()
                                       finds key via rka->cred
                                     wait_for_key_construction(key, false)
                                       <-- unkillable D-state deadlock

Because the requestor waits in UMH_WAIT_PROC, both tasks remain wedged until
reboot.

> +		if (ret =3D=3D 0)
> +			ret =3D key_link(dest_keyring, key);
> +		if (ret < 0) {
> +			key_put(key);
> +			kleave(" =3D %d [linkcheck]", ret);
> +			return ret;
> +		}
> +	}

[Severity: High]
Can a negative key rejected with EINPROGRESS trigger a NULL pointer
dereference here?

construct_alloc_key() uses -EINPROGRESS as a sentinel telling
construct_key_and_link() that an existing key was stored in *_key.
keyctl_reject_key() permits EINPROGRESS as a rejection error, which
wait_for_key_construction() returns as -EINPROGRESS.  Returning ret here
puts key and leaves *_key NULL.

construct_key_and_link() then mistakes -EINPROGRESS for success and returns
NULL.  SYSCALL_DEFINE4(request_key) only checks IS_ERR(key) and passes NULL
to wait_for_key_construction(), dereferencing &key->flags.

[ ... ]

> @@ -636,6 +651,14 @@ struct key *request_key_and_link(struct key_type *ty=
pe,
> =20
>  		key =3D key_ref_to_ptr(key_ref);
>  		if (dest_keyring) {
> +			if (READ_ONCE(dest_keyring->restrict_link)) {
> +				ret =3D wait_for_key_construction(key, false);
> +				if (ret < 0) {
> +					key_put(key);
> +					key =3D ERR_PTR(ret);
> +					goto error_free;
> +				}
> +			}
>  			ret =3D key_link(dest_keyring, key);

[Severity: Medium]
Does checking dest_keyring->restrict_link outside dest_keyring->sem race
with keyring_restrict()?

keyring_restrict() installs restrict_link with a plain store under
down_write(&keyring->sem), so this unlocked READ_ONCE() creates both a data
race and a TOCTOU window:

CPU0                               CPU1
request_key_and_link()
  READ_ONCE(dest->restrict_link)
  /* NULL, skips wait */
                                   keyring_restrict(dest, ...)
                                     down_write(&dest->sem)
                                     dest->restrict_link =3D restrict_link
                                     up_write(&dest->sem)
  key_link(dest, key)
    down_write(&dest->sem)
    __key_link_check_restriction() <-- checks uninstantiated payload

key_link() then invokes restrict_link->check() without key->sem while the
key is still uninstantiated or while generic_key_instantiate() is
concurrently writing key->payload.data[0..3], causing spurious restriction
failures or torn payload reads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210155852.2962=
043-1-jamesburton@meta.com?part=3D1
