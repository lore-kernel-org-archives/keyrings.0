Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258276;
	b=HTkhBHw6/tHajNDjV9c9YRkxYbHPehEhDAjVIqzxiYIWSpp7sm0itj1ZPZyV99uCR/98
	 ze9OtK/OW1oau+iOiZ5a89YpP+rGKBn7n09BlrwmDBeEOFIIC5wLLip1UWSyY2yb3q0C/
	 jAZLzzpWe6cQWvPkTdUeTmMHtIgH2t3+XuzzzdWHbkDUR5SHE1re7G0wpczW76NFwla1s
	 RHd90+ZSE6z09OgM7GMWLW7qHLSG5nJVB8anBfbAQWqiXDwjKTP4LCZyzNpHy9gzPpL12
	 MZiu5+axNXnzQO1VP0g1X8cBZs0ZF1Rnpsnjf4nbnZgBApsK/cCJ7zJ1+dIxfEEwCtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258276;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=tu1HoUXNEOpEi8qJPbULRUBYNEmpmah2e10azafO6Hw=;
	b=RYHTnBaZNRa3uswWJVGAHQsqc+t0wqxVb4/Hb+9sR9HxZfLfVvnqhTYf1WIzWLw6k78V
	 Jh954RqnpUCTdraeDZQ6kIa5bdzBeWI1t7hLxwYOuU92Dy0D45Zzjqy3pRQvoCNtK7eUR
	 pdBodlItLLhSEAPnMKaFBi4cXUrD0pfCD2/KXWJeE6ypuuAfDqW02UjQXMuenv0t9X41q
	 bfCg5S5fwp6Xn7JM/qdorSBYS3syTuQNXPIIzdzqvtnb3KNrq918Iy08IUNqfAM2ySL1T
	 wcN9UegwE2pG3wn4ZJ/OUbkEVFPmT0cveVlN/g4DoWvgUPOKL/yW1XtmicG74DMMWmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=WtnkFAmW;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB83606A327;
	Mon, 14 Dec 2026 14:24:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB83606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=WtnkFAmW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1797258273;
	bh=8JyT+0z6PWOZNTtMu0CjXD/qIXAXLOUplIjtLA7eD9M=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=WtnkFAmWa9EM5mstKBTILBEWiLdLCYSOOHlLAztzdNCTNqIjjwJfRhaxwyU8B2Ypl
	 7FUQ6bdnSYcix2+JQuonVibC7hWrBSbUcZR94xHugTm/Pk39PxJszOoq/2FeAwHM3N
	 mqPLEkAJPiC5/lRMN3BmpZS0gHxlGGuReS9aLvds=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:d341::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id 2AFF81C00D6;
	Mon, 14 Dec 2026 09:24:33 -0500 (EST)
Message-ID: <bdd16bf5cbf9de3eae58be56302f96d8edcb4cf1.camel@HansenPartnership.com>
Subject: Re: [PATCH v2 02/32] tcg: Add hash and HMAC helpers for TCG
 algorithm identifiers
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: Jarkko Sakkinen <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-doc@vger.kernel.org, linux-integrity@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org, Alec
 Brown	 <alec.r.brown@oracle.com>, Ard Biesheuvel <ardb@kernel.org>, "Daniel
 P. Smith"	 <dpsmith@apertussolutions.com>, David Howells
 <dhowells@redhat.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, Eric
 Snowberg <eric.snowberg@oracle.com>, James Morris	 <jmorris@namei.org>,
 Jason Gunthorpe <jgg@ziepe.ca>, Jonathan Corbet	 <corbet@lwn.net>, Jonathan
 McDowell <noodles@meta.com>, Justin Stitt	 <justinstitt@google.com>, Mimi
 Zohar <zohar@linux.ibm.com>, Paul Moore	 <paul@paul-moore.com>, Peter Huewe
 <peterhuewe@gmx.de>, Randy Dunlap	 <rdunlap@infradead.org>, Roberto Sassu
 <roberto.sassu@huawei.com>, Ross Philipson <ross.philipson@gmail.com>,
 "Serge E. Hallyn" <serge@hallyn.com>, Shuah Khan	
 <skhan@linuxfoundation.org>
Date: Mon, 14 Dec 2026 09:24:32 -0500
In-Reply-To: <20261214021420.1799762-3-jarkko@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
	 <20261214021420.1799762-3-jarkko@kernel.org>
Autocrypt: addr=James.Bottomley@HansenPartnership.com;
 keydata=mQENBE58FlABCADPM714lRLxGmba4JFjkocqpj1/6/Cx+IXezcS22azZetzCXDpm2MfNE
 lecY3qkFjfnoffQiw5rrOO0/oRSATOh8+2fmJ6el7naRbDuh+i8lVESfdlkoqX57H5R8h/UTIp6gn
 1mpNlxjQv6QSZbl551zQ1nmkSVRbA5TbEp4br5GZeJ58esmYDCBwxuFTsSsdzbOBNthLcudWpJZHU
 RfMc0ew24By1nldL9F37AktNcCipKpC2U0NtGlJjYPNSVXrCd1izxKmO7te7BLP+7B4DNj1VRnaf8
 X9+VIApCi/l4Kdx+ZR3aLTqSuNsIMmXUJ3T8JRl+ag7kby/KBp+0OpotABEBAAG0N0phbWVzIEJvd
 HRvbWxleSA8SmFtZXMuQm90dG9tbGV5QEhhbnNlblBhcnRuZXJzaGlwLmNvbT6JAVgEEwEIAEICGw
 MGCwkIBwMCBhUIAgkKCwQWAgMBAh4BAheAAhkBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAml2ZBI
 FCS3GUMIACgkQgUrkfCFIVNZKjQf/deRzlXZClKxTC/Ee2yEPqqS7mm/INUA49KdQQ5oIhSxkUBy0
 9J4qjMIo5F8ZFkFTqikBqeL35LKu7O7rn8WETfX8Bxvos3HUsl3jHo34DES4MUFIpoQPgtiLRGwLb
 K0cVCAArR2u2qj4ABmTRrs1I1kvdjEw6gatOuXtEe/j5O2fvfzTq9GBr0Q3n2IAsFXi4hLlx6VPE8
 tyWUZ8BWJKtih3JAeUiXFvASL3McV0rV9RnU0VbjEQEhSE7PMYhWpnDC9AyBb0lXJllQRvC3NSkUB
 8KVQgNNxRPss0WE/nBoZ4dFA42jTyzTz8lNylxZoAWV7WJb3QxVg4oCodRVrxxrQhSmFtZXMgQm90
 dG9tbGV5IDxqZWpiQGtlcm5lbC5vcmc+iQFVBBMBCAA/AhsDBgsJCAcDAgYVCAIJCgsEFgIDAQIeA
 QIXgBYhBNVgbnPItGJxvq2a34FK5HwhSFTWBQJgS5mYBQkbNYS9AAoJEIFK5HwhSFTWBpwIAL5Bk3
 5FB34U6iHmDzzgdCbxLTs43T/YQyJpcGIvopBvnI/fDY8oSG6Df64/O6B+1R+A8TDp6ZG5ysUWnCC
 6GuIaEHemBYkitMPglR6+sGCMQY7O0mlsPvdssvKK1KI9Bno4VU6ogaF2qVzefSqg1Djmf/DcsxWP
 rI/jdJ8FB5AYR2rjIdDFc+zRdAJuavo1/anyY2wgpFh/3R8IOYAEfWV9nGgYkf9+tA4EIn1sxE0I3
 L5oW2N3mbyRrkzuBwO8ztMCwqEPk7moWzhokcZqMXiAIahaZdkashJC+s2X2RZSGCy+g+pvY5NN4B
 BVG5XwLgVBqbHMTcxE0fbmPqz+q6O0LEphbWVzIEJvdHRvbWxleSA8amVqYkBoYW5zZW5wYXJ0bmV
 yc2hpcC5jb20+iQFXBBMBCABBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAmODZ5ACGwMFCRs1hL0F
 CwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQgUrkfCFIVNZu0Af/TzvL2/NdgAcw9uN3x60H8
 jc4QUq14VpxcFEFEMpcj1morkX/G93V+56HBBaXZj+yK8PhxIA/SIz+sU7C/0YvKuvzakP8ZX/7WJ
 e32SOUtjfr/VTaqjIBzNj6OxLvZpmNbBw7s6DwhhNpHOWqJ/1ml+PtDRDV71IB58yVqQjp1xlNKVl
 ZppcJ5908EJzsFnRIVjiQiDSKoppqB2BCibBbrWcln7CiWMyOC/cco6SIn6twH+f7+aivJ3xGcOE2
 a9gBKF5rNi9TBoX9oyPmshv/TDmnohsVrH7AYXlGYfZTk15SWEiROh1QX8/uD9wl/gcIv5EDUpT/F
 L2jzOsA5663bw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2 
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-14 at 04:13 +0200, Jarkko Sakkinen wrote:
> From: James Bottomley <James.Bottomley@HansenPartnership.com>
>=20
> TPM sessions and trusted keys both need to select a hash by its TCG
> algorithm identifier. Put the dispatch in linux/tcg_hash.h so users
> outside the TPM driver need not link against tpm.ko.
>=20
> Provide digest sizes and incremental hash and HMAC operations for
> SHA-1, SHA-256, SHA-384 and SHA-512 using the crypto library.

I think this should also have a selectable Kconfig option somewhere
(probably in lib or lib/crypto because that's the dumping ground for
things like this)

config TCG_HASH
	tristate
	select CRYPTO_LIB_SHA1
	select CRYPTO_LIB_SHA256
	select CRYPTO_LIB_SHA384
	select CRYPTO_LIB_SHA512

So any consumer can simply select TCG_HASH to enable all the hashes it
contains (and we only have one place to update if that changes).  There
should also probably be a guarded error in the header file to cause a
build failure if a user forgets to select this.

Regards,

James
