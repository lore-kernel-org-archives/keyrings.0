Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423086;
	b=ei47BKaudK1//MkBlCxk/NyYOPgCoiB9NSNoc8myyieO8ueA1qWwK5kYzLtBP3zf8qzJ
	 bSpeLHH9w+4zj44Cth7Fx0jH7g0jTogr9Bx4zWLMw8y3tw0ZpROr2yHpKMDhScm7xC+1l
	 YOvhe4gfCSODmkyXuy/P1QKgNgiV7VQz3kt7hNnwKwt5JTJ87UOsypatKtDJsk1o9EgAG
	 NGEHUFVKEExQ2OCtpQQD31IpA6BY4MzkKOiPv6rR6OmBue1Ji/ZjM0SMUWj0xiDR8+aJT
	 7H1w6l+Z9QurnaWJKl4tIeb/vL3jj+O5OZIlNhLND0XfRTd1qz56DobZnlGa8ycEXhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423086;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BnXfeAMhfYw42ltYE/f+FXpqVDijHdQ2Kr+3DSkEvDE=;
	b=5tW6jAU+0ot1Ol4Sknux7G2QcQvpqMgudKSA5uHzQ1dmwLF1dmHZTzMFqfcRr+w9ZnKA
	 kGjOxALj31Zs3I41o/aZg9gD2pnAdv1bLDG4/A90SeCenlTOuafGUkv7+g9Zzita75a9a
	 /Vk6rWBfDlvriGSgSwAvn+hSR6rel/YvkN/jS9HwSb4Aut1dJ9llgbih0RR36SPOiMFaC
	 9AKHKMf1ECEc5x3nZaZ8dEgCGbnlT7Dh587LC/9ANSFi1EBPXcIna4RGqH60cDlvUXdpL
	 8kFvl6X8xl1bGQXhm4ZYCvVyh8SW8dsLlDN+cZGBLhG5BrLSY/fVwPBiv5RndLOZVgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEIDLfjU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F884606A680
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 12:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEIDLfjU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 617391F01562;
	Wed, 16 Dec 2026 12:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423086;
	bh=BnXfeAMhfYw42ltYE/f+FXpqVDijHdQ2Kr+3DSkEvDE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QEIDLfjUV1pPqc4s00qDET45J0Z9a7w8o2surYS+zyxTFrS2kcH7XIeqDv4dSuaIE
	 Dljp1hKSVmJer+msXBikdwnSEHbDNT1utKOYJcM04R2bJXPiwzOrB4D3QYnVx+NAE6
	 3fnTWECJ40VnxlZky8RUHn7RIqQ1ho5Lhej2w/c1Et1Dkz3viYDL+2FepUnDiBptW1
	 GI4iKdIh747/Hb+xRPGasRM8kIpb2oz8HEtSEXYAgm6dVSRwEiK9hCbU0Zy5ii2Jiq
	 nrmGCtVlwEQa/g2P13GTXSJYhRlbEhuSmsau50Hm+jLPzr2ca1BWpCSZL7oQfwBzFG
	 8c13teYa4cV0g==
Message-ID: <sashiko-outbox-272979@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 02/11] nvme-keyring: use user_describe()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-dhchap-keyring-v4-v9-2-6fa48550137d@kernel.org>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-2-6fa48550137d@kernel.org>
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
Date: Wed, 16 Dec 2026 12:11:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvme-keyring: unused linux/seq_file.h include in keyring.c
--

commit 1b762d0a23aa2a50fe409ab24c45491dd66224ca
Author: Hannes Reinecke <hare@kernel.org>

nvme-keyring: use user_describe()

This commit removes the custom nvme_tls_psk_describe() callback and switches
nvme_tls_psk_key_type to use the generic user_describe() function.

> diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
> index 87cb51e1f5a7f..f3b6fb60b312b 100644
> --- a/drivers/nvme/common/keyring.c
> +++ b/drivers/nvme/common/keyring.c
> @@ -42,12 +42,6 @@ struct key *nvme_tls_key_lookup(key_serial_t key_id)
>  }
>  EXPORT_SYMBOL_GPL(nvme_tls_key_lookup);
> =20
> -static void nvme_tls_psk_describe(const struct key *key, struct seq_file=
 *m)
> -{
> -	seq_puts(m, key->description);
> -	seq_printf(m, ": %u", key->datalen);
> -}
> -
>  static bool nvme_tls_psk_match(const struct key *key,
>  			       const struct key_match_data *match_data)
>  {

[Severity: Low]
Can #include <linux/seq_file.h> also be removed from
drivers/nvme/common/keyring.c?  nvme_tls_psk_describe() was the only user of
seq_puts() and seq_printf() in this file, and include/linux/key.h already
forward-declares struct seq_file for key_type.describe and user_describe().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v9-0-6fa48550137d@kernel.org?part=3D2
