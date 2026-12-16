Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440155;
	b=DP7PLIwV/ANUt3m3HBwINjexL+AcPCwpzXYFrTN5I6BW4KKpIjUwospTJqE1VDv8Wp1h
	 lmMkP5KI3srVZD+lWQOI+ySop1UsfhR6257I+IfhoAyErb2/mrVpJfmqQKOp5qgHb60b6
	 WC1VZ12lQVytk+fsvdQhAUohWG+fXuU1aBYa6ETV5l1onUPoF6WeVSy/QFo3mX0MsOSqk
	 edNG1qWXf3wXxBEsHwsw6G/3fbQQSWnnZjbJLy+zE4pKFQtNEwA41KfpQPvpIjFDKlYC9
	 OqmTZzufA40iqcdKxspGelC0GNX8EFT51fhFTEnACFeBUCOfw7aEY9CFCmW1cTGeakA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440155;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=81mcetfy8Kn/QzDWimaZjQMNMoVHc1n7J9otVu/CiSQ=;
	b=BwmzJS//br3NZQhN3tL9yYL5RIkU8SC8G7QeuVpdoDAr5SNglZyAWr7gD2cfB1SykueJ
	 O6Gd2rNnZxi0MW5mC+PcpK+ZB4cjIqbOAbYZ/y7sRewO988OA8m8Bi2r3h4fRZTmM431E
	 SBuTaRhgtt/pHJ3ilV8KtLxPNL6wDD3c58L3WNmyDP+xHdMUpTEH5kktojWZg1MUHWo5+
	 1PDcAi10gAGP/Jfes8eW5ABKyZUd/2iD+BJHp2Y2GdYvpKednqGZ/4M3uEsSVNdplqK1r
	 Si20wP5P4BA6ihmXTWJ+cFmc+9P1BC1728SioV8KxCeXPSeZ+XrNkVAmbpfhI0gVYOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMl6S37l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18741606A690
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 16:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMl6S37l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB0801F01572;
	Wed, 16 Dec 2026 16:55:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440154;
	bh=81mcetfy8Kn/QzDWimaZjQMNMoVHc1n7J9otVu/CiSQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EMl6S37lOhrJk0MjXVtNuq4tEGh4rNufLOdExt9Mgo/fQ8U6ZEvCcEujp3iLuzTIW
	 2pFhwT9qyuM0pYwIKcCKdf0JaURUXxDOgkWc9rZOlwU85i51d89Oc/AG8lHoNEnyDG
	 zaC7gIVWXM8YeOnzrBF7myj2kX8JhAgYdBB1XsgYlMdVH0oxaP5NlsRGkM6AEHFqNX
	 KXrBiwh/kJ9gb8NIdaZq2l8B4pRlXm0CWg+uFrSuiX6Jo5yygkDX75R5dQqmJmJHtN
	 Tk50ioxvaT6hD3/t2GJ5luJYqB+BK9f8kfrOBrD5y/Cu2CpxE0oym4pGG0F0F3c95+
	 z2UVTZ9PrrT2Q==
Message-ID: <sashiko-outbox-273539@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 10/11] nvmet-auth: parse dhchap key from configfs
 attribute
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-dhchap-keyring-v4-v10-10-2aa8028e00fa@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-10-2aa8028e00fa@kernel.org>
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
Date: Wed, 16 Dec 2026 16:55:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] nvme-auth: NULL deref in user_read() on revoked DH-HMAC-CHAP
  key
--

commit 97a1a070e08f92e3a422149a3b7001f9bc210bfa
Author: Hannes Reinecke <hare@kernel.org>

nvmet-auth: parse dhchap key from configfs attribute

This commit parses DH-HMAC-CHAP secrets into struct key objects when
written to the host configfs attributes instead of storing raw secret
strings and extracting keys during controller setup, and removes the now
unused nvme_auth_extract_key() helper.

> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
> index 6457ad2adfa0f..6339ac3731ced 100644
> --- a/drivers/nvme/target/auth.c
> +++ b/drivers/nvme/target/auth.c

[ ... ]

> @@ -186,59 +192,48 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct=
 nvmet_sq *sq, bool reset)
>  		goto out_unlock;
>  	}
> =20
> -	if (!host->dhchap_secret) {
> +	if (!host->dhchap_key) {
>  		pr_debug("No authentication provided\n");
>  		goto out_unlock;
>  	}
> -
> -	host_key =3D nvme_auth_extract_key(host->dhchap_secret,
> -					 strlen(host->dhchap_secret));
> -	if (IS_ERR(host_key)) {
> +	host_key =3D key_get(host->dhchap_key);
> +	down_read(&host_key->sem);
> +	ret =3D nvme_dhchap_validate_key(host_key);
> +	up_read(&host_key->sem);
> +	if (ret) {
> +		pr_warn("host key %08x invalid\n",
> +			key_serial(host->dhchap_key));
> +		key_put(host_key);
>  		ret =3D NVME_AUTH_DHCHAP_FAILURE_NOT_USABLE;
>  		goto out_unlock;
>  	}

[Severity: High]
Can revoking host->dhchap_key after nvmet_setup_auth() trigger a NULL
pointer dereference in user_read()?

nvmet_setup_auth() pins a reference to host->dhchap_key on ctrl->host_key
and only validates it once during setup.  Because nvme_dhchap_psk_key_type
uses user_revoke(), revoking the key via keyctl revoke sets
KEY_FLAG_REVOKED and clears key->payload to NULL while leaving key->state
positive.

When authentication later runs nvme_auth_transform_key(), it only checks
key_is_negative(key) before calling user_read():

drivers/nvme/common/auth.c:nvme_auth_transform_key() {
    ...
	down_read(&key->sem);
	if (key_is_negative(key)) {
		pr_warn("%s: key %08x invalid\n",
			__func__, key_serial(key));
		up_read(&key->sem);
		return -ENOKEY;
	}
	key_len =3D user_read(key, NULL, 0);
    ...
}

user_read() unconditionally dereferences user_key_payload_locked(key)
without checking for NULL, crashing the kernel.  nvme_dhchap_psk_hash()
likewise dereferences user_key_payload_locked(key) without a NULL check.

Checking nvme_dhchap_validate_key(key) under key->sem in
nvme_auth_transform_key() would catch revoked keys before reading the
payload.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v10-0-2aa8028e00fa@kernel.org?part=3D10
