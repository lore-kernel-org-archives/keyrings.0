Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451542;
	b=UonqarViTKGCPP50Bu2hlk00cfr7qwbPjxEtv34QLSQEbLCWsIp1RZtaf8hwASZbze4I
	 3hq1mHKs4EfLC8PIiPSyvkpfQbs2Rnm8i9yufTm7R7vwaistXh1L/xynXWR3Hq2/H0CWm
	 MlzRgYmwVBAjkbXjHDN6TAKUz0igC1lRs6xdm7zrNMNQu8+BuqUKIqe+EijHektJVyIM3
	 MUhTjTow8kWwEbQu+R7DVk5FOd8w/AifvY0+yxz8a/eiTHNPoH9r5NridTD598n6J3+pN
	 0Vq+9QqLgxWnj6iFnf2nQhRIAed4HvA3ZBPXMgReH4Ctp2WLawyv5dqoQDrCzP4gjnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451542;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tIO5LmlyIOarn4MdPhGNnnZBD7HHU2H3l4JzY0JtFh0=;
	b=afNubh1mCcTpg6uzeVMIHPQoQiHoignJ+1h1UZQoj7czhUQsWoQKayAIjMA6pPJCdKEE
	 aNC1WKkp8+kGv52XIVblj9nxwKQzq9aup4NVtyMQ/dVSy3sIwNeT8ZCFuyZ69AaPeXbio
	 PSFmkTprIyDUor4mPpgXovRVpsxPs0zZk7fcRQIOTmYHxk/QF28V4SrCwbzrMYwVBzCef
	 /D4I5RKEIIVk4lPxFTeqFAUJAy7U33bcc2F0UcduWtEYqhQrjIWdNkewLEVeGYKRaJ6+w
	 fnWNnfWZIEzNY2WOBYrpBeByuJ/FLLO0/4HnKgDLxFLWtl08KyKZ5ypXYot85UmgamA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0H331EG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7EA606A31F
	for <keyrings@vger.kernel.org>; Mon, 28 Dec 2026 09:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0H331EG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F394E1F000D9;
	Mon, 28 Dec 2026 09:52:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798451542;
	bh=tIO5LmlyIOarn4MdPhGNnnZBD7HHU2H3l4JzY0JtFh0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b0H331EGbntsF3UdoN0ilA9H7GHjMdfdC2rg98x/Aouvp45QRWxm6MWIxQT0EjDKa
	 kIw6tYIIhvJwd3mlr9S8nsRRjW2rBhbZcpXJna2yOzK6OnpacYCpM8urAIEfGWXlC7
	 xzS96KE8WuRkMUespIe+vK/xcKjq+u4VZbOW6CL4jyMAmra2/CqGIPyj/lxQqaMnzU
	 mvGJJQJ/ZMCAT2S6xlf7Gj9vuwSuijyktxJuPVgxC2QiHbMma+6GDPQtQulYb/YEIi
	 SHeVW9CA9wQbYzaiRa1drRV0+HnsiwaXUtweWwm/FHFQfPJfAAb97kX8ZlhuYphsth
	 LNbTATdFFHp0Q==
Message-ID: <sashiko-outbox-290191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] keys: Add KUnit coverage for KEYCTL_MOVE keep
 guard
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mingyu Liu" <Edwardliu0214@outlook.com>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>
Cc: keyrings@vger.kernel.org, "Eric Biggers" <ebiggers@kernel.org>, "Kees
 Cook" <kees@kernel.org>, "Mimi Zohar" <zohar@linux.ibm.com>, "Randy Dunlap" <rdunlap@infradead.org>
In-Reply-To: <ME0P300MB06184CE17E7E9692D2042757AA22A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
References: <ME0P300MB0618DBEDFE7B0DB35A09285DAA22A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
 <ME0P300MB06184CE17E7E9692D2042757AA22A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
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
Date: Mon, 28 Dec 2026 09:52:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] keys: missing MODULE_DESCRIPTION() in tristate keyring_test.c
  module
--

commit 46c4dfb44f272024cac0a11090b8504c16b9d62f
Author: Mingyu Liu <Edwardliu0214@outlook.com>

keys: Add KUnit coverage for KEYCTL_MOVE keep guard

This commit adds a KUnit test suite for keyring key_move() operations,
covering normal moves, KEY_FLAG_KEEP rejection, and same-keyring moves.

> diff --git a/security/keys/keyring_test.c b/security/keys/keyring_test.c
> new file mode 100644
> index 0000000000000..0055b50224e91
> --- /dev/null
> +++ b/security/keys/keyring_test.c

[ ... ]

> +kunit_test_suite(keyring_test_suite);
> +
> +MODULE_LICENSE("GPL");

[Severity: Low]
Should this module also include MODULE_DESCRIPTION()?  Because
KEYS_KUNIT_TEST is tristate, building with CONFIG_KEYS_KUNIT_TEST=3Dm
causes modpost to emit a missing MODULE_DESCRIPTION() warning for
keyring_test.ko.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ME0P300MB0618DBEDFE=
7B0DB35A09285DAA22A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM?part=3D2
