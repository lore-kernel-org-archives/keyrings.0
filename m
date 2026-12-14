Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273840;
	b=eVKjgbGC59HDDzFpOA9P4CQSf9xAWxfrOSznu8wH2vTcKJXu+aM/kFuojqMw2CscUZOw
	 1hH7B+RwtpFSw7OzHgwcfuVgyrZ15NfgTloAUxU6ebJp1O3npQV7CQz1IAN9NpcKCU8DG
	 zPJR1ivzVh76Wzp0GXVZDbYOuJ+vb2neoZwSWOFHBBXL7x2uOLzQ8huttmQ/hxc2O3n79
	 rIrxaHue9zgm9kGJTOgC6j9pqB2vmlxterVGR8TzGpVsxv2+vJUePoVj9RAvt+TlAjIpz
	 2n4SBzNN/2gx/97tUN/wXb7lpu3GqHcyja+QtpwA/WrnSFDuuZZ/jKJnMAQrVk5r6Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273840;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=FEjMrZIulvOu1rsD/tQYl7+CpguABYbD2lKgEg+VXVQ=;
	b=XrIWBDRVXJuBqXbWmFiY4WCaCexPe0EHtGz+MeHWuJm5Kh6Rr6TjOMasG7Lbi/MCaxrm
	 qtk6QCwE5//cX3thQwQQ/tyx5jh6MjI6WQtbjXJqQHqif8vwnIZ/cB1B3/16u1J6XzgC6
	 rApbflTAVq8pYsuGQxVwMdxjDxwNTPnxaprcnC3A2FgjfOJebDqBKYlP7UbyKmtd5QxeG
	 PTIkjGvLnapqhkkeKhcahLV/r/xP1qhO2TsxXOsyxDrRtE7g5Dxs8LoXmc9o3CxU6sESp
	 K27kzzgAPgPObnYXa+Y71KadvgD7PqIlDFTmb2M2wPJuBlzogbPA/Ao5B8kLqr8GaIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=v6tg9dUp;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A04606A321;
	Mon, 14 Dec 2026 18:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A04606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=v6tg9dUp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1797273838;
	bh=0ehfQxAkyWnuFHtgP29KTR2MdOEvl8l+nc3sZB/G4iM=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=v6tg9dUpBaAY3RNe8859no36YhON6T2ZRxCGVKHpuChKL3NpXhKwhAoK/W6U5xuIv
	 XDT8zuYIP13IzY952pMoW6hlpZweUogVwHh06830y9Mj9xYwSYJSEupF394keYAINp
	 EKxQIo6yiJs0pCTCN7nnEk1TyuJrLsJ18ac6WZtw=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:d341::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id 5E5C81C033B;
	Mon, 14 Dec 2026 13:43:57 -0500 (EST)
Message-ID: <f93c6958f38149d82a46a205e94842cd69209dac.camel@HansenPartnership.com>
Subject: Re: [PATCH v2 29/32] KEYS: trusted: Support TPMKey PolicyOR branches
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
Date: Mon, 14 Dec 2026 13:43:56 -0500
In-Reply-To: <20261214021420.1799762-30-jarkko@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
	 <20261214021420.1799762-30-jarkko@kernel.org>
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

On Mon, 2026-12-14 at 04:14 +0200, Jarkko Sakkinen wrote:
> A PolicyOR digest alone does not tell the kernel which assertions to
> execute. Follow the tpm2-library policy compiler: each branch starts
> with PolicyRestart and the closing PolicyOR supplies the ordered list
> of branch digests.
>=20
> Verify each branch before replay and hash the concatenated digests
> without their wire lengths. Skip the remaining alternatives after a
> successful branch and try the next one only on an assertion mismatch.
> Also accept a single path whose digest is in a PolicyOR list.
>=20
> Allocate the branch stack for the root and at most one branch per
> command. Keeping the digests on the kernel stack exceeds the default
> frame size limit on i386 with Clang.

The current ASN.1 spec has no PolicyOR statement, largely because it
already contains Signed policy, which is effectively a mutable
implementation of PolicyOR ... and you can make it immutable simply by
shredding the key if that was the desire.  The reason is it's simply
easier to add single policy strands to existing keys one at a time to
make up the complete OR policy ... which can't be done with the true
policyOR because it has to be created all at once because of the lack
of mutability.

However, if PolicyOR were to be implement, it would be implemented
identically to how signed policy works using the authPolicy sequence.

https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#section-5

except that the prefix in=20

https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#section-5.=
1.2

would allow for the PolicyOR as well as PolicyAuthorize (and the prefix
would become mandatory).  That way the same mechanisms would easily
work for both.

You can see how this works (for PolicyAuthorize) in the original policy
patch posting:

https://lore.kernel.org/linux-integrity/20240524130459.21510-7-James.Bottom=
ley@HansenPartnership.com/

Where most of the added complexity is processing the signatures and
looping over the policy strands is quite easy.

Regards,

James
