Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831728;
	b=JOEgEAkGQwMAWRMQvKj+B6xMeAJvqi/+nMLBKiouIVgw9jhi8ADboSZPAbbehiIWRCi9
	 bHBDukqrx7XHKuxMk9bS+NqzWR6veSS9LS7Zd0pnOqbQX8AJOzz9bcFL+fpJZtaIsmmSc
	 jDSfYEqkZLIwJiJkqHzVTm3+HSeKM95NqvTT0RSCMV9M93wDh/GiELPjZHbLvHFFb+cj7
	 JCXKQjC190oAqVChhJEtToGafkXx4/XT0H3UuJvtsOVq5fVB11GDoGOoBErG1vig/9f8B
	 IoY32cWrSCb+DH8lZDwlP3QyF6S+jOGvVYFrAxRughJ5zkjtaepfq9Q1SNrSHj5Q8yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831728;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=DNfS/mgiIycGPzaayAaDxhrXd+lKpiYguOhjzdQ8t24=;
	b=zv2kngSgdhhTQ2N65SFerhz6Gc5PHvecBzasr87PVvE9c0VsXBVAsiXl6K0CzEC5Qiwo
	 3S0Yqot59swyJeRbTDjGxMQZg6pSwD+txbjE1FP27iRuYT1zB+zAlQ2CKOeyiOkV92kje
	 V01zowAJPBeelCftuh7qrXh7m8IdW0Hu5qHhF3WqTjwnOhr+d9vXeCWKNrlpgXjC5sfcA
	 SoPckKUVDkb9bsdF+YBi0rVGrcAybC6f+TNr+Udr1CIXVhYSFW7GCDUov+poo5NqzThv3
	 59CIDeqCNP9r/2BNAabc+b53uJ/LtGEFgNvNlmg5g7tnbhLcciBSA60RGuf31eAd43w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=HI5FP0Vp;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5547F606A31D;
	Wed,  9 Dec 2026 15:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5547F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=HI5FP0Vp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1796831724;
	bh=1iBvEqhdIH0ALtBxXVmPHygokTUU1HCjc7sMyPL9zp8=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=HI5FP0VpJDcXnvm8Qss5SbUPFh2fg2KvDs0A8CfUAvFbJMTry+lwk5aC9mrzi7qKC
	 fKqfyu/yFYGyiu3/6HLx0HoC3LhandffVsPkjD//Zyy6jOLQS9oOT0zKBNd91TFv8l
	 wYXPTW5OioEj0ILkFfHD+5VxOszLXqTOIO33N2wA=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:d341::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id 018871C03C9;
	Wed, 09 Dec 2026 10:55:23 -0500 (EST)
Message-ID: <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
Subject: Re: [PATCH 00/14] KEYS: trusted: Embedded TPMKey policy
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, keyrings@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-integrity@vger.kernel.org, 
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
Date: Wed, 09 Dec 2026 10:55:23 -0500
In-Reply-To: <20261209055715.GG2380@sol>
References: <20261207163555.1045690-1-jarkko@kernel.org>
	 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
	 <20261209055715.GG2380@sol>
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

On Tue, 2026-12-08 at 21:57 -0800, Eric Biggers wrote:
> On Tue, Dec 08, 2026 at 09:54:26AM -0500, James Bottomley wrote:
> > One of the benefits of looking at the history is that it shows the
> > subtle regression that this series introduces: before this, a key
> > could have any name algorithm the TPM allows; after this it must
> > have a sha256 name algorithm or policy will fail.=C2=A0 The reason for
> > this is that the hash algorithm for HMAC sessions doesn't depend on
> > any property of the key, so it was fixed at sha256.=C2=A0 However, the
> > hash algorithm for policy sessions has to match the name algorithm
> > of the key for the policy to succeed.=C2=A0 The 2024 patch does this,
> > but was based on the old shash forumulation which got replaced by
> > the library based one by Eric Biggers.=C2=A0 However, the problem with
> > the library implementation, as I noted at the time, is that it
> > doesn't accept hash type as an input (hash is the function prefix),
> > so, to fix this, you have to either to go back to shash for
> > sessions or add the hash variable functions to lib.=C2=A0 I do have an
> > updated patch that does the former, but I suspect the latter would
> > be more acceptable to Eric.
>=20
> drivers/char/tpm/tpm2-sessions.c has always used the SHA-256 library.

Yes, because it needs it for the HMAC and, as I said above, there's no
influence the key has on this, so we're free to select any hash
function.  Once we add policy sessions, the hash has to match the key
name algorithm, which we currently don't restrict.

> Originally it had an open-coded HMAC layer on top because the
> crypto_shash HMAC implementation was too hard to use.=C2=A0 I made it use
> the HMAC-SHA256 library instead.=C2=A0 That may be what you're referring
> to, but at no point has it used crypto_shash.

The policy addition in one of the mentioned patches does that because
it needs the variable hash:

https://lore.kernel.org/linux-integrity/20240524130459.21510-3-James.Bottom=
ley@HansenPartnership.com/

> If you really need to support multiple algorithms, it can be done
> straightforwardly by adding some helper functions to tpm2-sessions.c
> that switch on an enum to dispatch to the different functions.=C2=A0
> Unless you need a large number of algorithms (which you really
> shouldn't; you should carefully choose what you are supporting) it
> still tends to be simpler than using crypto_shash.

We don't get a choice here.  It's whatever name algorithm the user has
chosen for the trusted key they're trying to load.  The TCG allowed
hashes (the ones they've defined algorithm number for) are

sha1, sha256-192, sha256, sha384, sha512, sha3-256, sha3-384, sha3-512,
sm3-256, shake256-192, shake256-256 and shake256-512

But the mandated TCG hashes (the ones a TPM must support) are only

sha1 (now deprecated), sha256, sha384, sm3-256 (only in the Chinese
market).

> Note also that all the HMAC values are computed over short messages.
> Re-expressing those as one-shot operations rather than incremental
> ones would make that a bit easier and slightly more efficient as
> well.

So basically allocate a fixed message buffer of max size and copy into
it before doing a one shot HMAC over it and freeing?  Yes, we can do
that because our longest HMAC sequence is roughly 4x the hash size (so
a 256 byte buffer for sha512).

Regards,

James
