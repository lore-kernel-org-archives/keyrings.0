Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867341;
	b=OqaKkAAfB46D+XG1/MJSHfodQ53QJFK2CJA1Ey0qpjw1j5m61z9rjqDFciHK7TM9fDJ4
	 dnwJZr2+CH+1gOkbLDwSs4hYPkeXzyqpGrUBmfQRiRvrHXXrUxomRnRTpDWjrawgda43R
	 36/p2BCf1MZ5ZB5/ajx8Ew2lRvkBXhF9OBD8SWXVCGT2zCV2OYEIAsPN4eg4wBk2gSoLU
	 ipGKnYCrpu3YvdLg7zOXV/kd1xEyzMgslRsyxbaMDm2eIQ49vbMzfEYQAcogIGsKoipIa
	 +VsuOvGJd9ATRdYwFjhnY67LHwarkmIm9zPCLKmVgaW78zStoftfI1j+3bpqtBwDAiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867341;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1We2dyzBzRyUJzTStvji5egr+U871hRSXViFpuL5aOo=;
	b=JHEzlSSUjsVtYyRCO1g7w4LU4RruUqstLFsa/PuXWILqMn+PX4Ktj9gtP9KKkNMoW9fw
	 qXMtjTnxaWWZry/tBIO8vH6BhbsnTZUafbu0lFWJqnh9p2wv56rjMhD7llw9Mb4ddM9ds
	 XSMcXmpP2zOz5o1eygUlVmhG+ZnuXHSsvCrGBABP6eig8pCnwEznnxhnVfcb4LmwzJfcP
	 SY8L3vDtce9Ot9UEOA8sFHqlnVOOi42oprReV1ywcYTWljro3xafgbGGqC97BuZhbheWc
	 kgoQ+YvPjSOzKJY7EqBJl9j8Ci/KFcSFOp3bStM4pozHAXN68pl36ask8BMnQNioiIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lY9Bp37O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72E5606A31A;
	Thu, 10 Dec 2026 01:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lY9Bp37O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCE0C1F00A06;
	Thu, 10 Dec 2026 01:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796867341;
	bh=1We2dyzBzRyUJzTStvji5egr+U871hRSXViFpuL5aOo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lY9Bp37OVIw6Ydod4qtwI+85FcOqHeK8gd1FW7m6xqSxtZz6e4n0d9h5bCZ8tr4Ic
	 KwO8u9iWxqmBJNdOqYoFPk1iGwxeCNvFqBxOs1mHSvRtZCDzgHMQRAYaLcXV0ISsvf
	 LWi7LxZuYgruv3PikVzoZVmhNZvrfqsHt6FAiH3Ayd72WOB0dHSRLWGgpRqCVtC+Ff
	 Tyu/65w2K60LfQs07wRLEONqXouAGDFyhSljIfkeNsmx9D0Z76OxnLSVQPcsDkeQgD
	 qlnBeMfk7eJL3TbVNigzhjQPZSWG30RmacVeQ8RU4r5vVw59emkze30fHaW0XSCPIj
	 FtN2l1bMFGUag==
Message-ID: <sashiko-outbox-259969@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] keys: Preserve user key expiry across updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Burton" <jamesburton@meta.com>, dhowells@redhat.com, jarkko@kernel.org
Cc: keyrings@vger.kernel.org, linux-security-module@vger.kernel.org
In-Reply-To: <20261210013046.3454551-3-jamesburton@meta.com>
References: <20261210013046.3454551-1-jamesburton@meta.com>
 <20261210013046.3454551-3-jamesburton@meta.com>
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
Date: Thu, 10 Dec 2026 01:49:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] keys: user_update() leaves expired keys unusable after
  add_key()
- [High] keys: user_update() breaks add_key() on expired keys and alters
  UAPI
--

commit 2f0052e2080305eec2cdb51cd85a1c56acf09d29
Author: James Burton <jamesburton@meta.com>

keys: Preserve user key expiry across updates

This commit changes user_update() so that updating a positive user or logon
key preserves its existing expiry unless preparse supplied a finite value.

> KEYCTL_UPDATE initializes the preparsed expiry to TIME64_MAX.
> user_update() applies that value along with the replacement payload, so an
> update of a finite user or logon key also makes the key permanent.

[Severity: High]
Does changing user_update() also silently alter add_key() behavior for
existing finite user and logon keys?

add_key() reaches user_update() through key_create_or_update() ->
__key_update() whenever a matching key already exists in the target keyring.
The commit message only discusses KEYCTL_UPDATE, leaving this userspace
behavior change undisclosed.

Updating an active finite key via add_key() has cleared its expiry since
1da177e4c3f4 ("Linux-2.6.12-rc2"), and Documentation/security/keys/core.rst
documents that an expired key can be updated back to a normal state.

> diff --git a/security/keys/user_defined.c b/security/keys/user_defined.c
> index 6f88b507f9279..eb7cfdc99aac1 100644
> --- a/security/keys/user_defined.c
> +++ b/security/keys/user_defined.c
> @@ -108,8 +108,12 @@ int user_update(struct key *key, struct key_preparse=
d_payload *prep)
>  	if (ret < 0)
>  		return ret;
> =20
> -	/* attach the new data, displacing the old */
> -	key->expiry =3D prep->expiry;
> +	/*
> +	 * Attach the new data, displacing the old.  Preserve a positive key's
> +	 * expiry unless preparse supplied one.
> +	 */
> +	if (!key_is_positive(key) || prep->expiry !=3D TIME64_MAX)
> +		key->expiry =3D prep->expiry;

[Severity: High]
Can this leave an expired user or logon key unusable after add_key() reports
success?

An expired key still has key_is_positive(key) =3D=3D true and stays linked =
in its
keyring during key_gc_delay.  Because find_key_to_update() only skips
KEY_FLAG_INVALIDATED and KEY_FLAG_REVOKED, add_key() routes it into
__key_update() -> user_update() with prep->expiry =3D=3D TIME64_MAX.

With this regression, user_update() replaces the payload and returns 0 while
leaving key->expiry in the past.  Every subsequent operation on the returned
key, including KEYCTL_READ and KEYCTL_SET_TIMEOUT, then fails with
-EKEYEXPIRED in key_validate() until the key is unlinked or reaped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210013046.3454=
551-1-jamesburton@meta.com?part=3D2
