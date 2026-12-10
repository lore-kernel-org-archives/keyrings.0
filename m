Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919611;
	b=T31W7dB7P+mtmnSpdl7bzqjU5f1V4JENBSGKjE0jeQMEmMERSo1CwYcNOIaSll+zUB43
	 +BXR43gB44sBI7zHqgLi1GAUjL8/9wXR0ml56y9t6UC9C+TCYci+LxtJ1Jm/32aeZXwyd
	 UTjuaVgtjpQES4IP+LbB/IhUu6ttyJF5jkM5KLbVSGZE+9JjNac+TRbQk4TOSze0MbKcv
	 0zCAb0DRzZBZua39StrmD4PjH8TpnNhsvA0T6eT1oMDOh/QvQmCl97Mpyv2BkONNs/w03
	 VGXWXzgXXsYzf+iGQSceeDOFQk8wbr8We+uWrjwXMUWxFDXdq6s83KSFRO8Jnf3mqww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919611;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8LGmYSht/aPemRRYgvkSVznzkOY3qKnGXQpu7//k2tQ=;
	b=b50os8zys+EZovluu5b7Q/vzO4XssxAzPGZYYwKUrHf3U+0auYCksEzIvyqlKgXmaWKR
	 6qVifqnUCVBFL7eQh7cwmZnB8CElO/zbiYCqaJQ9j4LGx2sk5C06Iu4sSpUY7dvR6473R
	 KtT7rUs1zy7YtYi+xRPFz811BvNHp+ijTvZ6tB8sctpZKbi71LTLhnlA0uqmUXJFczhg9
	 B1UoODjHyPBPRTFzYoD9CC93ag5wCACJD5e06TO/kIdCdfzgEOF3w/6YqFiyTwV2cKpbD
	 DgckCgz9fM+OL+BJbQ9nRIqwH1e8xxwgH1N4D4ZHWa4mxXSsVekZ8pdLC7ExBuY+dFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNemnY9m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3DFD606A685;
	Thu, 10 Dec 2026 16:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNemnY9m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C6561F0092B;
	Thu, 10 Dec 2026 16:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919611;
	bh=8LGmYSht/aPemRRYgvkSVznzkOY3qKnGXQpu7//k2tQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hNemnY9mMiAgghd3fxCU4Eea4aGrzkzpMNCePzndzbpvxJNMhhtr51zxpvpMd9kGn
	 dNTuzc3ufpgRxrUbEi8X/4MjDA+vlD8Gw+pJW7+iByEwGRU5i29+u2Gltx1q0aeMFT
	 9ICaZk61z/oCa/Ol5Tbwk8R7QcQQK04w12jM2RMveIrkq21FVQClephpMeL+HzBN8E
	 c/pTyVldkte24mV5g1wwr6Hw7H2LIQAWuMg0oxzfBs4jZjS6r8H/OPcAfyWgE20KLQ
	 lmiQRplbVFIuVAQBfkrRZ5tjodBofq6v7i0vz3Wp83QdfziljmkMCqw2W5G5oPLtQL
	 jQmF5depa8aUQ==
Message-ID: <sashiko-outbox-261586@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] keys: Preserve active user key expiry across
 updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Burton" <jamesburton@meta.com>, dhowells@redhat.com, jarkko@kernel.org
Cc: keyrings@vger.kernel.org, linux-security-module@vger.kernel.org
In-Reply-To: <20261210155852.2962043-3-jamesburton@meta.com>
References: <20261210155852.2962043-1-jamesburton@meta.com>
 <20261210155852.2962043-3-jamesburton@meta.com>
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
Date: Thu, 10 Dec 2026 16:20:10 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] keys: KEYCTL_UPDATE TOCTOU across expiry clears finite expiry
  in user_update()
- [Medium] keys: user_update() clears expired key timeout without
  KEY_NEED_SETATTR
- [Low] keys: core.rst inaccurately states KEYCTL_UPDATE restores
  expired keys
- [Low] keys: core.rst inaccurately states KEYCTL_UPDATE updates expired
  keys
--

commit 10606be8aa0410918f5d3982b2f8bdcfa10aadc8
Author: James Burton <jamesburton@meta.com>

keys: Preserve active user key expiry across updates

This commit updates user_update() to retain an unexpired finite expiry on
positive user and logon keys when the preparsed expiry is TIME64_MAX, and
documents the behavior in core.rst.

> diff --git a/Documentation/security/keys/core.rst b/Documentation/securit=
y/keys/core.rst
> index a60b2f725a0b3..0d27830e81767 100644
> --- a/Documentation/security/keys/core.rst
> +++ b/Documentation/security/keys/core.rst
> @@ -502,6 +502,10 @@ The keyctl syscall functions are:
>       The payload is of length plen, and may be absent or empty as for
>       add_key().
> =20
> +     Updating an unexpired user or logon key through this operation or
> +     add_key() retains its finite expiry, while updating after expiry re=
stores
> +     the key without an expiry.
> +
> =20
>    *  Revoke a key::

[Severity: Low]
Does this paragraph inaccurately imply that KEYCTL_UPDATE can update an
expired key and clear its expiry?

keyctl_update_key() looks up the key via lookup_user_key(id, 0,
KEY_NEED_WRITE), which calls wait_for_key_construction() -> key_validate()
and returns -EKEYEXPIRED once the key has expired.  Only add_key() (via
__key_create_or_update() -> find_key_to_update()) updates an already-expired
key and restores it without an expiry.

[Severity: Low]
Can KEYCTL_UPDATE actually restore an already-expired key, as this note
suggests?

Because lookup_user_key() is called without KEY_LOOKUP_PARTIAL and with
KEY_NEED_WRITE, key_validate() rejects expired keys with -EKEYEXPIRED before
key_update() is reached.  Outside an expiry-boundary race, only add_key() c=
an
update an expired key during key_gc_delay, so the documentation should
clarify that KEYCTL_UPDATE fails with EKEYEXPIRED after expiry.

> diff --git a/security/keys/user_defined.c b/security/keys/user_defined.c
> index 6f88b507f9279..5c26c49b29d36 100644
> --- a/security/keys/user_defined.c
> +++ b/security/keys/user_defined.c
> @@ -109,7 +109,11 @@ int user_update(struct key *key, struct key_preparse=
d_payload *prep)
>  		return ret;
> =20
>  	/* attach the new data, displacing the old */
> -	key->expiry =3D prep->expiry;
> +	if (!key_is_positive(key) ||
> +	    prep->expiry !=3D TIME64_MAX ||
> +	    key->expiry =3D=3D TIME64_MAX ||
> +	    key->expiry <=3D ktime_get_real_seconds())
> +		key->expiry =3D prep->expiry;
>  	if (key_is_positive(key))
>  		zap =3D dereference_key_locked(key);
>  	rcu_assign_keypointer(key, prep->payload.data[0]);

[Severity: Medium]
Can a caller with only KEY_NEED_WRITE still clear a finite expiry via
KEYCTL_UPDATE by racing across the expiry boundary?

keyctl_update_key() validates expiry in lookup_user_key() ->
wait_for_key_construction() -> key_validate() without holding key->sem.
key_update() then takes down_write(&key->sem), sets prep.expiry to
TIME64_MAX, and calls user_update() without re-checking expiry under
key->sem:

CPU0                                 CPU1
keyctl_update_key()
  lookup_user_key(..., KEY_NEED_WRITE)
    key_validate()  /* unexpired */
  key_update()
    down_write(&key->sem)
                                     keyctl_update_key()
                                       lookup_user_key(...)  /* unexpired */
                                       key_update()
                                         down_write(&key->sem) /* waits */
    ...
    /* ktime_get_real_seconds() reaches key->expiry */
    up_write(&key->sem)
                                         prep.expiry =3D TIME64_MAX
                                         user_update()
                                           key->expiry =3D TIME64_MAX
                                             <-- clears finite expiry

If the clock reaches key->expiry between key_validate() and user_update(),
key->expiry <=3D ktime_get_real_seconds() evaluates true and overwrites
key->expiry with TIME64_MAX, making the key permanent instead of returning
-EKEYEXPIRED or keeping the deadline.  Re-checking expiry under key->sem in
key_update() would close this window.

[Severity: Medium]
Does resetting key->expiry when key->expiry <=3D ktime_get_real_seconds()
allow a Write-only holder to permanently resurrect an expired key without
KEY_NEED_SETATTR?

Neither key_type_user nor key_type_logon sets KEY_TYPE_INSTANT_REAP, so
key_is_dead() leaves expired keys linked in keyrings for key_gc_delay (300
seconds by default).  During that window, add_key() ->
__key_create_or_update() -> find_key_to_update() still matches the expired
key, and __key_update() checks only KEY_NEED_WRITE before calling
user_update().

A caller with KEY_NEED_WRITE (and write access to a keyring holding a link
to the key) can wait until expiry and call add_key() to reset key->expiry to
TIME64_MAX in place, resurrecting the same key across all keyrings without
KEY_NEED_SETATTR and defeating the Write versus Setattr separation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210155852.2962=
043-1-jamesburton@meta.com?part=3D2
