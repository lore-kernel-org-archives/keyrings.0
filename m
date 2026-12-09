Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790028;
	b=JSaH2yh3qVd08e7GclcU6CbxqmEuVlQ1mR3CvohjrvXs9eicM/iA1sCnnpuWZWcQpTi+
	 6sf9cmlH43xFWzDahyeKS+p+gxUGiBon5cT7ZfZMBBkGCGipyT9lmC1E8wqPCxxPIol2g
	 gsTG26D31nhSy+nccdHuXp+0ezcsKrz0GKzK6nr/6b24OqogmcYxx5I13lv/StsV6fg5L
	 4p+LL4lvKaFwmBQfQrVBl9eQ6JGBr8q+XHEg7HpATvAXDubfq3xFSLuzDEoOjZKASHBWn
	 vyXDc5Bvq7VFnW7tQATfJpPlbKlu9q9VsWPkdRnLhMLzPYNBm34nBkgbV4+RVO2ksag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790028;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=x7WqBkA5i8Ve0AQoVL5drJ1yPq1x4Zz9SkhQzyjrglM=;
	b=qZQFtAznoCF2lJpXv/jrlT5JlPYArxctHu+ixBIT4tBM+kZ3KzIT4a3DyYSFU+THeUp1
	 R+aG9q1ovSVPhwPjqptYjm0iAApXhwQ109CaLjcvqNOQBj95C8q6Tx5hVXzzvtk2YlPVJ
	 D5fGhdq8W8aS5WlBZPHpA7mvbR+X/w3Uqb8+Qaud/X52jbhBEgrDSi5BxX7BMZJjSMBi0
	 3TPpz653EIvOVcn4vJF3ETsMOc2tUt2Vsuxds+WbLXr81wbTIWAaZM0wDE4ot3hRLzQ7B
	 FlgDlcNjQ6ohAAslc4pdyDmdfl7uX+dyFLQ9ldw+MpON/0aMRHMyLaX85f+RjHvFcxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=V3s7hoTN;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E66606A31D;
	Wed,  9 Dec 2026 04:20:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E66606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=V3s7hoTN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1796790026;
	bh=tyoqxuE/pU9/e3L+2O0x1D65Od8BOYtIo8nq8ytlPEw=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=V3s7hoTN9/7K0yuQX67FxfWn5UI3NIST+iEQ6qlXKlSmbPyLmbsLmL6yT1mhQJf41
	 DMh5f8iQnQRk+G7JLnxlWayAMi0hMpOKvZOAofmFdR+cm4FK8MVohJR/pFR3uMUb11
	 K787+r9oVsAHkj2OwGbUckUTT07BIdMNTf2/HYII=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:d341::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id 6C2EB1C02EF;
	Tue, 08 Dec 2026 23:20:25 -0500 (EST)
Message-ID: <c63f807675e92ee291b9b4eff7f47658b24db654.camel@HansenPartnership.com>
Subject: Re: [PATCH 00/14] KEYS: trusted: Embedded TPMKey policy
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: keyrings@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-integrity@vger.kernel.org, linux-security-module@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, Alec Brown <alec.r.brown@oracle.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, Alice Ryhl <aliceryhl@google.com>,
 Andreas Hindborg <a.hindborg@kernel.org>,  Benno Lossin
 <lossin@kernel.org>, =?ISO-8859-1?Q?Bj=F6rn?= Roy Baron
 <bjorn3_gh@protonmail.com>, Boqun Feng	 <boqun@kernel.org>, Daniel Almeida
 <daniel.almeida@collabora.com>, "Daniel P. Smith"
 <dpsmith@apertussolutions.com>, Danilo Krummrich <dakr@kernel.org>, David
 Howells	 <dhowells@redhat.com>, Gary Guo <gary@garyguo.net>, James Morris	
 <jmorris@namei.org>, Jason Gunthorpe <jgg@ziepe.ca>, Jonathan Corbet	
 <corbet@lwn.net>, Miguel Ojeda <ojeda@kernel.org>, Mimi Zohar	
 <zohar@linux.ibm.com>, Onur =?ISO-8859-1?Q?=D6zkan?= <work@onurozkan.dev>, 
 Paul Moore <paul@paul-moore.com>, Peter Huewe <peterhuewe@gmx.de>, Randy
 Dunlap <rdunlap@infradead.org>,  Ross Philipson <ross.philipson@gmail.com>,
 "Serge E. Hallyn" <serge@hallyn.com>, Shuah Khan	
 <skhan@linuxfoundation.org>, Tamir Duberstein <tamird@kernel.org>, Trevor
 Gross	 <tmgross@umich.edu>
Date: Tue, 08 Dec 2026 23:20:24 -0500
In-Reply-To: <axhOQc0NIKVm4LEF@kernel.org>
References: <20261207163555.1045690-1-jarkko@kernel.org>
	 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
	 <axhOQc0NIKVm4LEF@kernel.org>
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

On Tue, 2026-12-08 at 20:36 +0200, Jarkko Sakkinen wrote:
> On Tue, Dec 08, 2026 at 09:54:26AM -0500, James Bottomley wrote:
> > On Mon, 2026-12-07 at 18:35 +0200, Jarkko Sakkinen wrote:
> > > OVERVIEW
> > > =3D=3D=3D=3D=3D=3D=3D=3D
> > >=20
> > > Seal data in userspace and load it into the kernel as a trusted
> > > key. The TPMKey blob carries the policy alongside the sealed
> > > object [1]. This lets the kernel open its own TPM session and
> > > unseal the data when the policy is satisfied. The plaintext stays
> > > in the trusted key.
> > >=20
> > > By large all the implementation is derived using [2] as the
> > > reference implementation, and cross-checking with [1] in order
> > > make sure that all match.
> >=20
> > It would have been nice to cover the history of this as well: Key
> > policy was actually part of the original ASN.1 key handling patch
> > back in 2019 (in a very rudimentary form) and the last policy
> > implementation patch was posted in 2024:
> >=20
> > https://lore.kernel.org/linux-integrity/20240524130459.21510-1-James.Bo=
ttomley@HansenPartnership.com/
>=20
> Hmm... Let's see.
>=20
> The history of this patch set roots to James Prestwood's patch set
> and the TPMKey loader is based on tpm2-tpmkey and tpm2-policy-
> language. I used those as a known tested references because tppm2sh
> is the only tool I'm familiar and has the best spec coveerage. The
> head of the patch set was cut down from trusted asymmetric keys.
>=20
> So I think, if I got his right (can be corrected):
>=20
> 1. The previous work should be definitely listed.
> 2. The spec should be listed. It's the main reference.

Yes, that was this patch from 2020:

https://lore.kernel.org/all/20200518172704.29608-1-prestwoj@gmail.com/

It didn't have any policy pieces per-se, but it did want the ASN.1
parser, which is currently embedded in trusted_tpm2 because it needed
to be usable by the crypto subsystem.  If the asymmetric TPM key in
crypto ever happens (a big if because there were crypto objections, but
on the other hand Matthew's hibernate image signing patch is a private
TPM key use within the kernel, so there are needs) it probably means
that both policy and parsing shoud be in separate files in
keys/trusted/ so they can easily be exposed or moved.

> This was good question because it reminded me of one issue I could
> not solve in the Rust implementation, and since my implementation
> follows that, it also has a one knob difference.
>=20
> For PolicyPCR and PolicyCounterTimer, openssl_tpm2_engine encodes
> commandPolicy in policy-hash order, while the draft says "TPM ordered
> command body".

You mean for the policy, the hash extension is CC||selection||PCRhash
but the actual TPM2_PolicyPCR command sequence is CC, [session],
PCRhash, selection?  Yes, that's an anomaly; usually for simple
commands the policy update follows the command body ordering; I don't
know why the TCG did it differently for this one. Did you want section
4.1.2 to note there can be exceptions and the expectation is that the
ordering will be the sequence that's used to compute the policy hash,
so it doesn't have to be swapped?  Essentially for simple commands the
format is identical to Ken Goldman's policy maker format (which follows
the ordering used to create the hash, so it can be simply hashed to
produce the final policy value).

> The other parts were interesting but I response them separately as
> especially second take requires some weighting.=20
>=20
> Variable hash algorithms from your patches is useful but I think it
> might have KDFa bug (not sure).

I did test it with several hashes ... I would expect that if it
produces a wrong value that would show up in the HMAC since KDFa is
used to derive the HMAC key.

> There's some features in your 2024 patch set that I think would
> make sense (multihash at least). I will go through them with=20
> time and document and credit all the derivative work.
>=20
> Thanks for bringing this up.

You're welcome,

Regards,

James
