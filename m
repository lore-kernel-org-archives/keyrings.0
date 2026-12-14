Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268761;
	b=kDt3Ndvhi5EBpMBi8WnSNuWCx/swuYZ3XEElXkKf/2D3upD5TkFHdo0clXD+BFk/D2nS
	 Jl4wFolizCotyYA6ppkvBlRSpk7TvgM+wYsVnGuqA3Kz+ndWcgPvirXH80kR4mb0SNLN0
	 WvtnEtK3csAYANgitPCt5fO0SyhK6DEAhVmv0s3gYQGzBC3LuNQc2oO9Qp+o/1Zh1C6zw
	 Ht8fkZmHBRaEv5KVWMc49ar2R29oQlB+4xGhXp02KcN3SqZldyi+IaAEOSeK/XId5k+2Y
	 AelmuzZVHHs5BXZTaufW40Tw/jl6GvjPFa8j0fxC4YBvFFQNHqZOY4mu8YGLwFm/CKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268761;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=yBDc0VkmQaqhDUmUmq8N/UqEBOHd0/267Rjr1vcJRoI=;
	b=xFEhaHFxzYcFEQGH0gLiFyFMl44b6Fhd34zIco4pX8FPM/F/1Nr95JNWvaxtWKJhck/S
	 zjc2yDeS/rbHcBptcjR6wPXp1fSKJaO74LioWfEkOiqHoa8P0xlOt1rRtOz9IfZSlYQCO
	 CEqeKB53GKEkt7BRn8nzdBTLSJNmIhqGIDe8TCOHyTwBmtEGM1/T2HpVhaquOty+ol/h3
	 G43IiKYSkTcKhcGAuoLcTHPlASWgucj6+6WP8t6m8p2OKsBwiLzq5Wv54V3Y8I70SW7Pg
	 P06CKKGAf/coevIH2ZuGdiDny3KOpWv+lLpytRg1aFTlkkUmaixN3UyB+TdYEC/OPkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=h1zZ+tVe;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E0D60A2605;
	Mon, 14 Dec 2026 17:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E0D60A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=h1zZ+tVe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1797268759;
	bh=yBDc0VkmQaqhDUmUmq8N/UqEBOHd0/267Rjr1vcJRoI=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=h1zZ+tVe9KI4BcrTXwBkF7c+zLbulSEUV960/EiLPrmVu8FNtK89dyIwXTbOJ8VwQ
	 bOzvf0JzAx8EOne7Gv8f16UNo5kkoN1Re23j5gSbOSuVWCLUb56CwZaVk1LUH4VMey
	 8U1J7MCagW/Ukoe5eGEBwvZlq6luKAVr4Cu5YMwM=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:d341::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id 741F71C01FE;
	Mon, 14 Dec 2026 12:19:18 -0500 (EST)
Message-ID: <32a8d3f585f08d3f19a591c456fc6cf597627dd8.camel@HansenPartnership.com>
Subject: Re: [PATCH v2 13/32] tpm2-sessions: Authenticate the session
 attributes in the response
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
Date: Mon, 14 Dec 2026 12:19:17 -0500
In-Reply-To: <20261214021420.1799762-14-jarkko@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
	 <20261214021420.1799762-14-jarkko@kernel.org>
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
> The response HMAC covers the attributes returned by the TPM. Using
> the command attributes instead assumes that the two bytes are always
> identical. Use the byte read from the response for HMAC verification.

Actually, there's a security reason for the current behaviour: the TPM
isn't allowed to change the attributes in a response, so if it tries
the hmac should fail, which is why the command attributes are used.

Regards,

James
