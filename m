Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423704;
	b=eiyxGghr4D+BNZfvtadZ/qViG5+WfvaKABCssOKtoVBCyKb59Pmk0CO0K21HaMSHDheH
	 8e8JzCZZScAx8RSf2vAXj0YC/Oy8bhMbEzwgzihkvsFtyiRjTF8iHar/mRKkkiT/pj8jV
	 RTS/HIGIDax9ZwtQ5D4kRRqovlcYKYZoJWTgGZsa4FCfix5Znb2uA5w/cV1Mc+0TuKDtd
	 RsLZPx0cvdVRzuNGEnYFVjeERffMyPx5EKjzUnIlydS+0FvSYFXhLuW5Qh4ZB54VeHgQ2
	 0Z4if24XQzeKXPM1eJ+pP7Kujc1xgS6Y1G64xj64/6TokH2t3NWgHVL+7Tls5UFyDsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423704;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/Kzqu6TxvnbMzTyns1w4rVr4vuyN1oKfYNLFkAiv9M4=;
	b=0hZIWHaaI+hV6kt3ucRlmdfrs6BfzTOCCDM0BrH0rmcZ9jQjZ1czr2N3uDshlpnUjGBk
	 Er4ykxxTVL3OjNoeujvJgjcIUsb0gJVWllGIkIBCp3TC8slYo1DOLezuE2d+CBl+vGA4d
	 y+QVYJ+/haAsp4ZDPOEdT+zpGchGog74zdCpiFTIB9lFYNmMpKvwk8WKXQM/sAiJnfEb/
	 ZetI4znD44MQwJ7rKPHJFXrH4Tsz65bKW4kuENHP5H3tQwcwo+0WHjEwv7oAkgL0B4w/i
	 K/3f+1KuphRHc0azk6rpNis8eHG4FxWeSoFtPkZh7kCl/x6gLT0Pbo4wwIN203hh/3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9hkeTFv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B8D9606A320
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 12:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9hkeTFv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AFDD1F01562;
	Wed, 16 Dec 2026 12:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423704;
	bh=/Kzqu6TxvnbMzTyns1w4rVr4vuyN1oKfYNLFkAiv9M4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B9hkeTFvj3gPESG3QZsVi4qjWrOhVx1vYd6jb6KVARZAMi9R2dxfQWbSGCPLoWRpQ
	 o/EYpISsJcaSfPfuLkdFuhVS8lrtaMKQAbT6+O3QXMHQtr4mq+hhrFu4RgdI1QpkYI
	 JBmqoDx63XW6FQZO9Wj18XgVWa1t3LPVXhEqR81mnwIV6k+CoK96X5PBUtEl95rpZm
	 01wAtqg4Lpo4z9NlUF694bDZ+VRavTaxbOQeEG7k31a7lU5uyCIjvwWOCiVAznRRMQ
	 ffa8w1EN+Xejc2GJv5qqNe/9aPHkYVZfHAw/Cn9WIPEywVrfPYGO+V9lQPkZye35EM
	 T6c/Mpman2FGg==
Message-ID: <sashiko-outbox-273008@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 09/11] nvme: parse dhchap keys during option parsing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-dhchap-keyring-v4-v9-9-6fa48550137d@kernel.org>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-9-6fa48550137d@kernel.org>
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
Date: Wed, 16 Dec 2026 12:21:42 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] nvme: nvme_auth_init_ctrl() discards ctrl_key validation
  error code
- [Low] nvme: nvme_dhchap_validate_key() kernel-doc documents inverted
  return
- [Low] nvme: sysfs-nvme omits kxchap hex format and dhchap_secret key
  errors
--

commit 68810fdab466fc2e91b0a545a14fd2019f474213
Author: Hannes Reinecke <hare@kernel.org>

nvme: parse dhchap keys during option parsing

This commit parses DH-HMAC-CHAP secrets into 'dhchap' keys during fabrics
option parsing, stores key references in nvmf_ctrl_options, and adds the
kxchap_host_key and kxchap_ctrl_key sysfs attributes.

> diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stab=
le/sysfs-nvme
> index 1826df9161d24..764c181ba2c67 100644
> --- a/Documentation/ABI/stable/sysfs-nvme
> +++ b/Documentation/ABI/stable/sysfs-nvme
> @@ -183,6 +183,24 @@ Description:
>  		Only available when CONFIG_NVME_HOST_AUTH is enabled and
>  		for fabrics controllers.
> =20
> +What:		/sys/class/nvme/nvmeX/kxchap_host_key
> +What:		/sys/class/nvme/nvmeX/kxchap_ctrl_key
> +Date:		December 2026
> +KernelVersion:	7.4
> +Contact:	Hannes Reinecke <hare@suse.de>
> +Description:
> +		kxchap_host_key: Shows the key serial of the key containing
> +		the DH-HMAC-CHAP secret for this controller.
> +		Reading returns "none" if not set or an error code
> +		if the key is invalidated.
> +
> +		kxchap_ctrl_key: Shows the key serial of the key containing
> +		the DH-HMAC-CHAP controller secret for bidirectional authentication.
> +		Same format as dhchap_key.
> +
> +		Only available when CONFIG_NVME_HOST_AUTH is enabled and
> +		for fabrics controllers.

[Severity: Low]
Should this ABI entry specify that kxchap_host_key and kxchap_ctrl_key
format the key serial as 8-digit lowercase hex without a 0x prefix?
kxchap_host_key_show() and kxchap_ctrl_key_show() print the serial with
"%08x\n", unlike the adjacent tls_key entry which explicitly notes hex
formatting.

Also, dhchap_secret_show() and dhchap_ctrl_secret_show() now validate the
key via nvme_dhchap_validate_key() and fail reads with a negative error
code when the key is invalid, revoked, or expired, which is not yet
documented in the dhchap_secret / dhchap_ctrl_secret ABI entry.

[ ... ]

> diff --git a/drivers/nvme/common/keytype_dhchap.c b/drivers/nvme/common/k=
eytype_dhchap.c
> index 9faf54524027a..9f8dc6e804183 100644
> --- a/drivers/nvme/common/keytype_dhchap.c
> +++ b/drivers/nvme/common/keytype_dhchap.c
> @@ -267,20 +267,27 @@ static struct key_type nvme_dhchap_psk_key_type =3D=
 {
>  	.read           =3D nvme_dhchap_psk_read,
>  };
> =20
> +/**
> + * nvme_dhchap_validate_key - validate a DH-HMAC-CHAP key
> + * @key: key to validate
> + *
> + * Checks if @key is safe to use and a valid DH-HMAC-CHAP key.
> + * @key must be locked when calling this function.
> + *
> + * Returns: %true if @key is valid %false otherwise.
> + */
>  int nvme_dhchap_validate_key(struct key *key)
>  {
>  	int ret;
> =20
>  	if (!key)
>  		return -ENOKEY;
> -	down_read(&key->sem);
>  	if (key_is_negative(key))
>  		ret =3D -EKEYREVOKED;
>  	else
>  		ret =3D key_validate(key);
>  	if (!ret && key->type !=3D &nvme_dhchap_psk_key_type)
>  		ret =3D -EKEYREJECTED;
> -	up_read(&key->sem);
>  	return ret;
>  }

[Severity: Low]
Does the kernel-doc return description invert the actual return contract
of nvme_dhchap_validate_key()?  The function returns 0 when @key is valid
and a negative errno (-ENOKEY, -EKEYREVOKED, -EKEYEXPIRED, or
-EKEYREJECTED) otherwise, which is the opposite of %true/%false in C.

[ ... ]

> diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
> index ebb5031ca5c36..4ade36dbfacc5 100644
> --- a/drivers/nvme/host/auth.c
> +++ b/drivers/nvme/host/auth.c

[ ... ]

> +	host_key =3D key_get(ctrl->opts->dhchap_key);
> +	down_read(&host_key->sem);
> +	ret =3D nvme_dhchap_validate_key(host_key);
> +	up_read(&host_key->sem);
> +	if (ret) {
> +		key_put(host_key);
> +		pr_warn("dhchap host key %08x invalid\n",
> +			key_serial(ctrl->opts->dhchap_key));
>  		return ret;
>  	}
> =20
> -	ctrl->ctrl_key =3D nvme_auth_extract_key(ctrl->opts->dhchap_ctrl_secret,
> -				strlen(ctrl->opts->dhchap_ctrl_secret));
> -	if (IS_ERR(ctrl->ctrl_key)) {
> -		ret =3D PTR_ERR(ctrl->ctrl_key);
> -		ctrl->ctrl_key =3D NULL;
> -		goto err_free_dhchap_secret;
> +	if (ctrl->opts->dhchap_ctrl_key) {
> +		ctrl_key =3D key_get(ctrl->opts->dhchap_ctrl_key);
> +		down_read(&ctrl_key->sem);
> +		ret =3D nvme_dhchap_validate_key(ctrl_key);
> +		up_read(&ctrl_key->sem);
> +		if (ret) {
> +			key_put(ctrl_key);
> +			key_put(host_key);
> +			pr_warn("dhchap ctrl key %08x invalid\n",
> +				key_serial(ctrl->opts->dhchap_ctrl_key));
> +			return -EKEYREVOKED;
> +		}
>  	}

[Severity: Medium]
Is -EKEYREVOKED intentionally hardcoded here instead of returning ret?
nvme_dhchap_validate_key() can return -EKEYREJECTED, -EKEYEXPIRED, or
-ENOKEY in addition to -EKEYREVOKED, and the host_key check right above
propagates ret directly to callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v9-0-6fa48550137d@kernel.org?part=3D9
