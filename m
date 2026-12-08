Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741671;
	b=uqCQcNDvu4NqP9eVy5Fmoh+qWT/Mc5byoS8A/FknYwHJqf/Vg4rSE10pyLFAKMj0chZs
	 vDwVhY+sCDpWVlxeILpPd3zuLTemMzNgnJokSFjdhjMO+ccJDSBTZtuNzX6ClUvb5PABR
	 9HuAkS5Y5pHGtPAdtuMSpBT6IqtgVzmnTkR4QM5pEhCTVAsNnya9hopvWUp/RAO94cKPv
	 2ioTOcv5Nc9xSUHFvgs4OZues+86iA939rRvZihL9FPhBrJc2fFBtWe0HIg9/gR91mYYb
	 1B3SdFmxUC/2D8J0EQqYrKG4V+Xtj5a7HMzaAUvtOPJNgcUIUZ3UBPL7dndnTd0s8nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741671;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=7WoPmjPuB9g9WcVYei0nQfZ4nrF2KpblHBpC+DSkNAk=;
	b=ohR8PXx3KKOK1XvvdXOXmeTIxADPBl0egzC4Y+Hicon5/vwGXdeeSxEvCgdVXSTGMY1O
	 WfhzRb1gQVmGTXABXdumKqT5RgKwz50GCf+lDPx4mxocZDu7ZAifWY+TT8yuHYDl1HKVl
	 pr+LrW0BUycOiu3imUv+Z5t50U69ca/gBC9r38+/OGsQrmNXVwxZO86hCjmCj3nW2wA+w
	 Q0xFtISTO9PdWBccd+x963imAtFwlUHc+IXfzPrThhqStj2Oz2Tm1qeNS7Ul8/RcbEXHo
	 NgtWCxuy43LRFdW+WLldlCvrhzSmHo3E2EwwSCQEoIwL0FFoKT6F0ds/t4Y/zt9fRdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=DGapFBdi;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0616606A69E;
	Tue,  8 Dec 2026 14:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0616606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=DGapFBdi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1796741668;
	bh=VG24Wj9qWAcHjCMRnhVtFcfJII5fUz8Pm5TBKgOcryg=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=DGapFBdizKPZfyqPAIkI0b56HoL3rJv5+m1W6moEaxuYvDEkRwhHptVJerHZoa3ES
	 cylRJ/XIA6S1k+Uxb6XJprudqEIrTcrqmII1LJn8VAIl5DLLNE1hCpqloXPxH6pB74
	 gB0a2e1TuYFbxkOfUpmfmg0D/bxQEaFUlFeTrz0U=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:d341::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id 77BAD1C0421;
	Tue, 08 Dec 2026 09:54:27 -0500 (EST)
Message-ID: <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
Subject: Re: [PATCH 00/14] KEYS: trusted: Embedded TPMKey policy
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: Jarkko Sakkinen <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-doc@vger.kernel.org, linux-integrity@vger.kernel.org, 
	linux-security-module@vger.kernel.org, rust-for-linux@vger.kernel.org, Alec
 Brown <alec.r.brown@oracle.com>, Alexandre Courbot <acourbot@nvidia.com>,
 Alice Ryhl	 <aliceryhl@google.com>, Andreas Hindborg
 <a.hindborg@kernel.org>, Benno Lossin	 <lossin@kernel.org>,
 =?ISO-8859-1?Q?Bj=F6rn?= Roy Baron	 <bjorn3_gh@protonmail.com>, Boqun Feng
 <boqun@kernel.org>, Daniel Almeida	 <daniel.almeida@collabora.com>, "Daniel
 P. Smith" <dpsmith@apertussolutions.com>,  Danilo Krummrich	
 <dakr@kernel.org>, David Howells <dhowells@redhat.com>, Gary Guo	
 <gary@garyguo.net>, James Morris <jmorris@namei.org>, Jason Gunthorpe	
 <jgg@ziepe.ca>, Jonathan Corbet <corbet@lwn.net>, Miguel Ojeda
 <ojeda@kernel.org>,  Mimi Zohar <zohar@linux.ibm.com>, Onur
 =?ISO-8859-1?Q?=D6zkan?= <work@onurozkan.dev>, Paul Moore	
 <paul@paul-moore.com>, Peter Huewe <peterhuewe@gmx.de>, Randy Dunlap	
 <rdunlap@infradead.org>, Ross Philipson <ross.philipson@gmail.com>, "Serge
 E. Hallyn" <serge@hallyn.com>, Shuah Khan <skhan@linuxfoundation.org>,
 Tamir Duberstein	 <tamird@kernel.org>, Trevor Gross <tmgross@umich.edu>
Date: Tue, 08 Dec 2026 09:54:26 -0500
In-Reply-To: <20261207163555.1045690-1-jarkko@kernel.org>
References: <20261207163555.1045690-1-jarkko@kernel.org>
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

On Mon, 2026-12-07 at 18:35 +0200, Jarkko Sakkinen wrote:
> OVERVIEW
> =3D=3D=3D=3D=3D=3D=3D=3D
>=20
> Seal data in userspace and load it into the kernel as a trusted key.
> The TPMKey blob carries the policy alongside the sealed object [1].
> This lets the kernel open its own TPM session and unseal the data
> when the policy is satisfied. The plaintext stays in the trusted key.
>=20
> By large all the implementation is derived using [2] as the reference
> implementation, and cross-checking with [1] in order make sure that
> all match.

It would have been nice to cover the history of this as well: Key
policy was actually part of the original ASN.1 key handling patch back
in 2019 (in a very rudimentary form) and the last policy implementation
patch was posted in 2024:

https://lore.kernel.org/linux-integrity/20240524130459.21510-1-James.Bottom=
ley@HansenPartnership.com/

One of the benefits of looking at the history is that it shows the
subtle regression that this series introduces: before this, a key could
have any name algorithm the TPM allows; after this it must have a
sha256 name algorithm or policy will fail.  The reason for this is that
the hash algorithm for HMAC sessions doesn't depend on any property of
the key, so it was fixed at sha256.  However, the hash algorithm for
policy sessions has to match the name algorithm of the key for the
policy to succeed.  The 2024 patch does this, but was based on the old
shash forumulation which got replaced by the library based one by Eric
Biggers.  However, the problem with the library implementation, as I
noted at the time, is that it doesn't accept hash type as an input
(hash is the function prefix), so, to fix this, you have to either to
go back to shash for sessions or add the hash variable functions to
lib.  I do have an updated patch that does the former, but I suspect
the latter would be more acceptable to Eric.

The reason this all matters is that CNSA2.0 (the US NSA crypto
requirements doc) doesn't allow sha256 so CNSA compliant TPM keys are
going to have to use larger hashes for name algorithms and thus policy.

Regards,

James
