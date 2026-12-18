Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587164;
	b=uqKcuLQtr1p6Re9nMplO5a/6jSQ/rzufRG3utu87xsu6DpqB815dWesAU8/1urL5MPfB
	 713d5byX7sqf41OAMFMPZ0lu/cNEIR8yFo7fIpsayMIIdaURowIAk9rO+1HSPMKNLUUoI
	 h6nNBTy2BKzAXQJp5gFwZFtOsbYj68l5z7iU7V80WLE18eVp8fvo2MudqG2hD32zD+klF
	 pI1u+F6BggQIhGquJuR9Z7gzN5HGVeJep2a60OeWQsNsXLXDBlPcWTC1gfTEr/rJHjXF3
	 HeAASKhCOxqz+xjEhrHjWwG6+sjWS2ScolDXIZy4evYEFSHmh0vTVvgE9JXVVDN1Yrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587164;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n1qzPC1wKaJus66AiQPT7q03D3Lh4hCuiTfxTum1qOE=;
	b=Y3Jh4oPW6MQ1KJwyaHtmk2BuqbwC0MRmdDVikuvWCsqB7gFMFCB5ITCKGB2iNsbEQgRK
	 ugqBaoJPFT+DEOt6iOp8ks3WhqkaLwud2nIU4OG3t1a79NLzO293NMwZmuRn3wCHU0H4L
	 bWdIHz7LhITMJ9KJf46mxxFT28GSllV+upfw+E8VZBmIobcJahy8qBfkI1f3ifpEix49j
	 F5uzOiNzr+Fn2PMixCVkJhgO+j23CeD7STgobkNLNmgV38gfckVyj750ovHccb22a1eHo
	 Trb69BVF1ONcrTnBxvKMlFjF1g2+QHGwW3QbecQKv4xKik/N7vgovnmWEZSWEVUjuUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gF6EJ/6I";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BB7606A32D
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 09:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gF6EJ/6I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88B931F000D9;
	Fri, 18 Dec 2026 09:46:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587164;
	bh=n1qzPC1wKaJus66AiQPT7q03D3Lh4hCuiTfxTum1qOE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gF6EJ/6I/OLPhndTkEoxJOJSR6AFV48I2Csijy88KHEdeeYiuhcR6DfM2Bz6MRgVY
	 9I57Mj0s5pv/l59w4M8Ndqg7AcwTlYf1Cp63G1fmVbozxUrs9zj5UJwSWVtGpKdgKe
	 Um0DDntMsYvmpHiazFZaKDV9ZOwU0Xieh4JwUH2zwoBQqG/BfqwThYw+IkF1ilaIqz
	 wA7XNsp66qao8jEEA/y8RK4zaaZtPUr2oE9FaYUgffPD5D2WuDFQRrzVrRo5RCPmyA
	 NWUk7Er9jJ+P3U9PoVIhQgy29EB4S6+002OpwJm+FXpGFLsaXR6ymBpW5UWQCXZA/o
	 eUHRAE3gK39tQ==
Message-ID: <sashiko-outbox-277226@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 07/11] nvme-keyring: add 'dhchap' key type
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261218-dhchap-keyring-v4-v10-7-12bb3090bc9a@kernel.org>
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-7-12bb3090bc9a@kernel.org>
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
Date: Fri, 18 Dec 2026 09:46:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] nvme-keyring: unnecessary rcu_barrier() in
  nvme_keytype_dhchap_exit()
- [Low] nvme-keyring: memchr() and strlen() truncate dhchap keys at
  embedded NUL
--

commit f7cb7d630fee974c97497d88a8877ee69b79914c
Author: Hannes Reinecke <hare@kernel.org>

nvme-keyring: add 'dhchap' key type

This commit adds the 'dhchap' key type in a separate nvme-keytype-dhchap
module to store DH-HMAC-CHAP secret keys using a user-type compatible
payload, with a read callback returning the base64-encoded format.

> diff --git a/drivers/nvme/common/keytype-dhchap.c b/drivers/nvme/common/k=
eytype-dhchap.c
> new file mode 100644
> index 0000000000000..d282d327091a9
> --- /dev/null
> +++ b/drivers/nvme/common/keytype-dhchap.c
> @@ -0,0 +1,245 @@

[ ... ]

> +	datalen =3D prep->datalen - offset;
> +	p =3D memchr(data + offset, ':', datalen);
> +	if (p) {
> +		*p =3D '\0';
> +		datalen =3D strlen(data);
> +		datalen -=3D offset;
> +	}

[Severity: Low]
Can mixing memchr() and strlen() here silently accept malformed keys with
embedded NUL bytes?

memchr() scans past embedded NULs to find ':', while strlen(data) stops at
the first NUL.  For a payload like "DHHC-1:01:<valid-base64>\0garbage:",
datalen is truncated at the NUL before base64_decode(), which would
otherwise reject 0x00 bytes and return -EINVAL.

Arbitrary trailing bytes after the ':' are also silently ignored.
Computing datalen as p - (data + offset) and rejecting trailing data
after the delimiter avoids both.

[ ... ]

> +static struct key_type nvme_dhchap_psk_key_type =3D {
> +	.name           =3D "dhchap",
> +	.preparse       =3D nvme_dhchap_psk_preparse,
> +	.free_preparse  =3D user_free_preparse,
> +	.instantiate    =3D generic_key_instantiate,
> +	.update         =3D user_update,
> +	.revoke         =3D user_revoke,
> +	.destroy        =3D user_destroy,
> +	.describe       =3D user_describe,
> +	.read           =3D nvme_dhchap_psk_read,
> +};
> +
> +static int __init nvme_keytype_dhchap_init(void)
> +{
> +	return register_key_type(&nvme_dhchap_psk_key_type);
> +}
> +
> +static void __exit nvme_keytype_dhchap_exit(void)
> +{
> +	unregister_key_type(&nvme_dhchap_psk_key_type);
> +	rcu_barrier();
> +}

[Severity: Low]
Is rcu_barrier() needed in nvme_keytype_dhchap_exit()?

nvme_dhchap_psk_key_type uses the built-in user_defined.c callbacks and
this module never schedules any module-local RCU callbacks.  Calling
rcu_barrier() unnecessarily stalls module unload waiting for unrelated
RCU callbacks across all CPUs; sibling nvme_keytype_psk_exit() omits it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dhchap-key=
ring-v4-v10-0-12bb3090bc9a@kernel.org?part=3D7
