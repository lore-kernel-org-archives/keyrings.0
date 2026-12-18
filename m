Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600320;
	b=5OOA/Qgek+L4bFt/m3AZsc3gTXDEFbf6sE5hxShP6euBF+zDBnO3Eqlu+ByMhkBPFD0h
	 Fxaev39uRfOBsmxd53+xultkwtaJN6C6AgLWuJzg8t5HuplVe6k3FRellGkbQPBizTf6I
	 tQPICzCgn1MUn8EE+Du7ZblV2m3f34snUW/Z2ZKt9G6b0DbYHrAj8Sxa6g0c5LU7h4e8c
	 336hLwG4ZzZlk9K9KhTgHz3PF4GtwmIi7aCP7upfri0LSB+ahVVIaHrCRqtMXfBcpWJb1
	 5S6ca8R8pxFLSp9OHWeswhAdDReBd/VkFngH4UblLL84l/MeB4inNHHn0PjNuxU4QTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600320;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dt5e946Y6mgQ2NruXRed8/yandjnM+vLIueNWJH4Myk=;
	b=hu/C9+sjxqP8mzH5xRnH0itfa6JMO7fINS9au8rqioiy8/oy6bNXwPvKbogNuQ3ceIIn
	 eM4S031SYiiSmmZQblDZqU9WiD7jAUw/2xK+cUFjtSl1pdLI6wkqqULEyDxswTEHddeyd
	 hOzaaw/XQmhCF3XrJpU3S3AsaBENromTkxkgnXAl5RzuVNooHj7wpQowr6IbIKP2YayOC
	 hc3eA0IczBbiOJDeCVSeCXLNxNxfVSUobtBKvux1680APf04abvlasnJVM9/iBmpke2Xk
	 UN/rNsIcF/A9KhSAaF4NPAmi1vbNs6c9x/cIg2FFvnJ/TW1lU2ddM99pfdSFc+5qDCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4IU5esR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C329606A32D
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 13:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4IU5esR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A881E1F000DE;
	Fri, 18 Dec 2026 13:25:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600320;
	bh=dt5e946Y6mgQ2NruXRed8/yandjnM+vLIueNWJH4Myk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O4IU5esRJfXOkVZjs4g8H3qmf+6eKEnQzlZ6fmg/OGp4hVgJTLB+rj3cuC98zsf14
	 7GC4+yJGlwjC3Gr+TaXT4Pc8/xmokhc7WT0DtIt0Z7Sm7qwSvsbQ5Tvv+T7n7+hhuh
	 dGQgqth1BCHKp+xth4sJ/hufgEB/bNE9ax4WZs5DcbknFEDGtZw/hqLb2n/TDAGoAG
	 WCeppkmITQ0VNw1/DatCeVx7CTJghZz+tYAHPBX1VasR7wxuYU1xeFDma45UQhtOFS
	 VWFI1N+QbVKxfmuCeQK43rvnPOahRkvBF0Ck5OASatqpo5YUi/eVwkc3FEB3zFPgel
	 +GMRxBJU0+61Q==
Message-ID: <sashiko-outbox-277770@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 07/11] nvme-keyring: add 'dhchap' key type
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org, "Martin
 Belanger" <martin.belanger@dell.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v11-7-4f55c49de35a@kernel.org>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
 <20261218-dhchap-keyring-v4-v11-7-4f55c49de35a@kernel.org>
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
Date: Fri, 18 Dec 2026 13:25:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] nvme-keyring: wrong NVMe spec cited in nvme_dhchap_psk_read()
  doc comment
- [Low] nvme-keyring: nvme_dhchap_psk_preparse() truncates keys at
  embedded NUL
--

commit 764a1946ec757c552053a6977d3e442d6772b834
Author: Hannes Reinecke <hare@kernel.org>

nvme-keyring: add 'dhchap' key type

This commit adds a 'dhchap' key type in a separate module to store
DH-HMAC-CHAP secret keys using a user-type compatible payload, with a
read callback that formats the key in base64-encoded form.

> diff --git a/drivers/nvme/common/keytype-dhchap.c b/drivers/nvme/common/k=
eytype-dhchap.c
> new file mode 100644
> index 0000000000000..92a988e483c39
> --- /dev/null
> +++ b/drivers/nvme/common/keytype-dhchap.c
> @@ -0,0 +1,236 @@

[ ... ]

> +static int nvme_dhchap_psk_preparse(struct key_preparsed_payload *prep)
> +{

[ ... ]

> +	datalen =3D prep->datalen - offset;
> +	p =3D memchr(data + offset, ':', datalen);
> +	if (p) {
> +		*p =3D '\0';
> +		datalen =3D strlen(data);
> +		datalen -=3D offset;
> +	}

[Severity: Low]
Can nvme_dhchap_psk_preparse() accept malformed keys containing an embedded
NUL byte before a colon?

memchr() scans past NUL bytes in the binary payload, while strlen(data)
stops at the first embedded NUL.  A payload such as
"DHHC-1:01:<valid-base64>\0garbage:" is truncated before the NUL, so
base64_decode() never sees and rejects the 0x00 byte.

Trailing bytes after the closing colon are also silently ignored rather
than rejected.  Computing datalen as p - (data + offset) and checking that
no unexpected bytes follow the colon would catch both.

[ ... ]

> +/**
> + * nvme_dhchap_psk_read - read callback for dhchap key types
> + * @key: key to read from
> + * @buffer: buffer for the key contents
> + * @buflen: length of @buffer
> + *
> + * Formats the DH-HMAC-CHAP key in base64-encoded form as
> + * defined in the NVM Express TCP Transport Specification Rev 1.1,
> + * Section 3.6.1.5 'PSK Interchange Format'. The payload of @key

[Severity: Low]
Does this kernel-doc comment cite the wrong NVMe specification?

Section 3.6.1.5 'PSK Interchange Format' of the NVMe-TCP Transport
Specification defines the TLS PSK format (NVMeTLSkey-1:...), whereas
nvme_dhchap_psk_read() outputs the DHHC-1: DH-HMAC-CHAP Secret
Representation defined in the NVM Express Base Specification.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dhchap-key=
ring-v4-v11-0-4f55c49de35a@kernel.org?part=3D7
