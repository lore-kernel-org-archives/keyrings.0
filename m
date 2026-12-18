Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610573;
	b=T2z2ztZNJ4hKzC5MUjbWi2qzFlqC9vKxeWt5Ln99QVDjMBZrW5rssoW/EmwxN8FTS9Th
	 mGZqWJ8Uw8EEjGgxH0Iruz3EbVKclVePe9t/jSHf5cAepLlAl24bMSUlXaL8UROT1gJ4i
	 BadoOgt5TPjYZfXdZ3PgTp+avWoMPnIa5jlfdRvPc9YU0Ua1AD98B2RAcUSiZm/ZgtyRQ
	 U4Ptbephj6dQZgaCSCdos1W9nzy6T7CUrcU3lmuLrecqoFvBAbXfXgMN63etT0oB1J37A
	 loX7V0gXyfSYwIkFUMNjiRf7Hd9nVYGjU+om1tSt1BwYpBdAXidXsspsDzdn9Hwe54A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610573;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h1z82kQuBV5dBMwvLOyXwnO1HfQ/8Zwcnao0QxQUguI=;
	b=qSFh3qcwER5VoHF4B3VaJPswpTyYtXBiG7nIR4n5IebKTOAH0Uy0jamLrB4+2ROIYLNI
	 bMg1xHBGXmErmwvWDgTdI9GFzFQogf9eZM/SpEg6iR7xWfy9T9HhZpOF5C505NlohMzxt
	 jlQWG00/Zq/LTD25XZn4POvOvL7i1V+4bpqERlYFIu8xVqSWEs9ZW3p1njEr1BIuB69fr
	 QDDiXmZRZ/dGAcoCOx2AQ3nXsJWC+ufljSNd/6P4TSivDCxNAEqL5Dq40sl4G1Qm+Pl5g
	 Jha2UTGcYjaS/eRgxcqRnVlCweMoMx0Vs/+x0th/upcmmLmMRCHivNUUP9TJYeBvF8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSqSvAxU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6654606A32E
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 16:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSqSvAxU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD09B1F000DB;
	Fri, 18 Dec 2026 16:16:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610573;
	bh=h1z82kQuBV5dBMwvLOyXwnO1HfQ/8Zwcnao0QxQUguI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LSqSvAxUD4ABMne7n51p4RKqOxcbFy8JtAp5xnSPmsrAX4nlJuYytPRHg3heUtoqT
	 fZ7BfBVdyuIHM7CZ0V1c/IdQq3zouGAYlhyj+bE8ukr1wAHDSItCiy8cwRcRe2hZiO
	 bt7PslAwWGmoihjeFBWg/4OjPbErPC2nqx5CaMtJBjorVg3jOHAdGscu7TW9+8bdMs
	 mkpmAzdx/DeDHo+xDibeKV6zLhWba30Ojust1n82Uq0yoMbEPoqt6j/gAt3KHv/5aS
	 2w8dQTA+7IUFmfGpeVC1M81+tpsT65AelPvNw2t3aVhLzEzzXJhXXKU1x+BMGhj7aQ
	 slPgeZP4z93Hw==
Message-ID: <sashiko-outbox-278160@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 07/11] nvme-keyring: add 'dhchap' key type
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
In-Reply-To: <20261218-dhchap-keyring-v4-v12-7-e6c531595986@kernel.org>
References: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
 <20261218-dhchap-keyring-v4-v12-7-e6c531595986@kernel.org>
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
Date: Fri, 18 Dec 2026 16:16:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] nvme-keyring: wrong NVMe spec cited in nvme_dhchap_psk_read()
  doc comment
- [Low] nvme-keyring: nvme_dhchap_psk_preparse() truncates keys at
  embedded NUL
--

commit 1825cec971d366d978f001b948c265781af1dfc7
Author: Hannes Reinecke <hare@kernel.org>

nvme-keyring: add 'dhchap' key type

This commit adds the 'dhchap' key type in a separate module to store
DH-HMAC-CHAP secret keys with a user-type compatible payload and format
them in base64 when read.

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
Does mixing memchr() with strlen() here allow malformed payloads with an
embedded '\0' byte to be accepted?

If userspace passes a payload like "DHHC-1:01:<valid-base64>\0garbage:",
memchr() finds the colon past the '\0', and strlen(data) then stops at the
embedded '\0'.  The shortened datalen hides the '\0' byte from
base64_decode(), which would otherwise reject it.

Any trailing bytes after the closing colon are also silently ignored rather
than rejected.  Computing datalen =3D p - (data + offset) and checking that
no unexpected trailing bytes follow the colon would avoid both issues.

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
Does this comment cite the wrong NVMe specification?

Section 3.6.1.5 'PSK Interchange Format' of the NVMe-TCP Transport
Specification defines the TLS PSK format ("NVMeTLSkey-1:..."), while
nvme_dhchap_psk_read() outputs the "DHHC-1:..." DH-HMAC-CHAP Secret
Representation from the NVM Express Base Specification.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dhchap-key=
ring-v4-v12-0-e6c531595986@kernel.org?part=3D7
