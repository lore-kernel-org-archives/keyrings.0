Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021449;
	b=3gpZtAGX8Bw3OcR5fa+FC2bVaSoXrjqGjGgTUTA5U5LPrP9K/X4PdMl1JLHg+es6vGBE
	 4bbpnIaoHUxc9XajMLmL1X7oLyDkNgxpAMP+6BN2yAZyY5W16n50zZ90mDg/RijeD9C2K
	 XNR88nf78KVXAs4leaetH1chcO0gymgexyq+E8attXdX6hKuIGTj01i6tTX2okFYdzRcv
	 tTdRndcEOjIZjy06tw4HQdh5uS8VpGDJRi2+I5TLyJmf5MH52FlFrRzFTMgYs0NFvUvPy
	 aGzzJqAmK6TDMPIcaPoqkq2p7BLMMwGbc0cizbc/LwpvZx4vjBN0r1AjezdtOWFvmpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021449;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=JsPIA76fU3Giod7twbuBSh2Ft9A+3CRJLzgrBKkDN7s=;
	b=Pn+YtK9n8zUycNb2Q4mjzstMzkYuNCKWq0K62/h3258o8bisUraeqCfa6cEBTVNmBAK9
	 6ZXzT7D97rXdvnHsx5HIaP0eQKo8GBCkYnuhkoBezP6YLAqGyfi8xiheXyglfKxdRmNgn
	 ppEyO5gdp3bo5mgI6guwTTSk7PoJMq5mVGQQnXuXTj4dTyk/ar84J6dC0Zp58PaBpk1Q1
	 NdQ0iO3UTaog/hxLLSUk60HN0CtLgZN4bh5e7GNwcfZM0yU3mYB2614M7RHj5kGmZj3Zc
	 8bQ2ONsdSwaDf/IyIa2OiYrWh9tUfbrg+KDX9fkhX1rmxULXSltkLIqZ2uTEnFQlY0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=iJV8HBik;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81F9606A31A;
	Fri, 11 Dec 2026 20:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B81F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=iJV8HBik
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1797021447;
	bh=51Dp2SLh0CDnMEzjiS0VO3Hjc5xH/IXTcCWQ5rr+wqM=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=iJV8HBikPmTktCw2D4dyERVMGgEtTlByKrS72RJdL1l63DyCu3VqjHZk5T3LLiqyG
	 ABrELZxQXkpsyyhofVqgH4hE6NMRy14uIdYWi6QhgbHu9e15igscKsGwUT1PUzQwj0
	 QF34cri9YHK4FFUShQ3Ocayjsmlucf6BoZimgNHg=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:d341::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id 5B9CB1C0384;
	Fri, 11 Dec 2026 15:37:26 -0500 (EST)
Message-ID: <f961f1e016d066b89279f8d736cd34c949f1e617.camel@HansenPartnership.com>
Subject: Re: [PATCH 00/14] KEYS: trusted: Embedded TPMKey policy
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Eric Biggers <ebiggers@kernel.org>, Jarkko Sakkinen <jarkko@kernel.org>,
 	keyrings@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-integrity@vger.kernel.org, linux-security-module@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, Alec Brown <alec.r.brown@oracle.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, Alice Ryhl <aliceryhl@google.com>,
 Andreas Hindborg <a.hindborg@kernel.org>,  Benno Lossin
 <lossin@kernel.org>, =?ISO-8859-1?Q?Bj=F6rn?= Roy Baron
 <bjorn3_gh@protonmail.com>, Boqun Feng	 <boqun@kernel.org>, Daniel Almeida
 <daniel.almeida@collabora.com>, "Daniel P. Smith"
 <dpsmith@apertussolutions.com>, Danilo Krummrich <dakr@kernel.org>, David
 Howells	 <dhowells@redhat.com>, Gary Guo <gary@garyguo.net>, James Morris	
 <jmorris@namei.org>, Jonathan Corbet <corbet@lwn.net>, Miguel Ojeda	
 <ojeda@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>, Onur
 =?ISO-8859-1?Q?=D6zkan?=	 <work@onurozkan.dev>, Paul Moore
 <paul@paul-moore.com>, Peter Huewe	 <peterhuewe@gmx.de>, Randy Dunlap
 <rdunlap@infradead.org>, Ross Philipson	 <ross.philipson@gmail.com>, "Serge
 E. Hallyn" <serge@hallyn.com>, Shuah Khan	 <skhan@linuxfoundation.org>,
 Tamir Duberstein <tamird@kernel.org>, Trevor Gross	 <tmgross@umich.edu>
Date: Fri, 11 Dec 2026 15:37:25 -0500
In-Reply-To: <20261211203132.GK2497031@ziepe.ca>
References: <20261207163555.1045690-1-jarkko@kernel.org>
	 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
	 <20261209055715.GG2380@sol>
	 <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
	 <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>
	 <20261211192856.GG2497031@ziepe.ca>
	 <29512c95d383d2faba71aad42010f703bcc17478.camel@HansenPartnership.com>
	 <20261211203132.GK2497031@ziepe.ca>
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

On Fri, 2026-12-11 at 16:31 -0400, Jason Gunthorpe wrote:
> On Fri, Dec 11, 2026 at 02:32:39PM -0500, James Bottomley wrote:
> > On Fri, 2026-12-11 at 15:28 -0400, Jason Gunthorpe wrote:
> > > On Fri, Dec 11, 2026 at 02:17:37PM -0500, James Bottomley wrote:
> > > > On Wed, 2026-12-09 at 10:55 -0500, James Bottomley wrote:
> > > > > On Tue, 2026-12-08 at 21:57 -0800, Eric Biggers wrote:
> > > > [...]
> > > > > > Note also that all the HMAC values are computed over short
> > > > > > messages. Re-expressing those as one-shot operations rather
> > > > > > than incremental ones would make that a bit easier and
> > > > > > slightly more efficient as well.
> > > > >=20
> > > > > So basically allocate a fixed message buffer of max size and
> > > > > copy into it before doing a one shot HMAC over it and
> > > > > freeing?=C2=A0Yes, we can do that because our longest HMAC
> > > > > sequence is roughly 4x the hash size (so a 256 byte buffer
> > > > > for sha512).
> > > >=20
> > > > There turned out to be no efficiency gain with this, and we
> > > > compute hashes over the entire command body anyway, so it's
> > > > easier to verify as a drop in replacement if the current form
> > > > is kept without allocating and cleaning up a consolidated
> > > > buffer.=C2=A0 The way it works is that a new tpm_hash.h is doing th=
e
> > > > switches and with a constant hash and code unit proximity, the
> > > > compiler seems to do a good optimization job at reducing
> > > > unnecessary conditional branching.=C2=A0This could all be moved int=
o
> > > > lib, but keeping it in tpm allows us to use the TPM algorithm
> > > > number as the switch rather than having to flip back and
> > > > forward between crypto and TPM algorithm numbers.
> > >=20
> > > There a couple places coming that need to use the TCG defined
> > > hash numbers for hashing, it would be nice if there was some way
> > > to not have it tied to tpm2??
> >=20
> > Well the TCG defined hash numbers are the ones the TPM2 uses ... or
> > did you just want a more generic function prefix?=C2=A0 I mean it's
> > doable, but the algorithms all have a TPM2_ prefix as well ...
>=20
> I'm less fussed about the name, it would be nice if it wasn't in
> tpm.ko..

It's not, if you look.  The actual hashes are entirely static inlines
in the header file tpm_hash.h because it's used by both the tpm code
and the trusted keys code.

Regards,

James
