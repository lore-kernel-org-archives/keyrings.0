Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271955;
	b=1Vwnq5wf8z4egG1re61bpyQ14JZ7oLKrXZ6/N7kAR9RnpZAZIWCXLOmXlGQmVVAEgKK/
	 PF7GvlxndyZfxvoGul6YfzZ66VBpn3yAyOsFMx6yPK9iSMJbAtphQFbhPjeg065ikv3dw
	 EITyJealt/8JiOVNrxu97TpTxESC4BjTjL+xxq9npaT5kehRmecLfUhj6V4tSyXqYmh2v
	 iJE6XRBWIsrSw7mhG0By7ViabzQc6gWleyu/pemNE6RNDKsM47MBlbGDlh94bhH+RPVhH
	 z7diNDreAoTRokoft0VvsaWKEkn48yWk0Wsbe6/1o2NyXPwg7zzF6Ey5Kgu1umDLueA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271955;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=o+QfUmX2dMmUz/GfBR9Sg4KygPx6VGQuYuO1Gi0uld4=;
	b=l9xwuys+OzVoSjYGRel5us6Y91+xbN5/mwGhAZmm4feyLiImyvXkLO1q/CUNDS3vPCNx
	 8JuXMU3mncQNkuZpFGhBYhPruA6FtFw4FDIAQRCOXlVH8DUPnefL7xknf/n1IJA/911rE
	 QnerQwG84f0UBPQ4PvpFbe3RB9FGfzO7uES1nhB1GgOnbfKky8rQ5cGcF3Lh9Yzznowt6
	 waweZy1IB/8wk/OZxDYTRATjdRPsg5tIjky4kQh4Jr5K5VRucmJZtpOxi4fhc60sAqLI8
	 iJGcDdA0HRiBYuqXMqvLMibXlT5R9M4UudstAIhnwBpw3ewFJYtonAJnHIVKYwahNRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=qFfX8DKX;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144D8606A32D;
	Mon, 14 Dec 2026 18:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 144D8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=qFfX8DKX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1797271953;
	bh=EPeU9LIoFH4ksjVaRHLTVVOX6PAMEWoS415Cw4pa4EA=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=qFfX8DKXVdjeppfOHN8Msn2beJjyr3dLLq6y3EyDMKZQp4134cY7jRrAG9irDBqTk
	 d9bLUMQxVorFw4pgUD0vjJJsQq0PyQNsyFuXJ7RPkiuMsZZFwYF64CIJDij5ySmtMK
	 6KXSMqpuaT24gP9f2RrXcD2SFmACxdKHCa4L3psw=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:d341::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id 3DC7B1C00A3;
	Mon, 14 Dec 2026 13:12:33 -0500 (EST)
Message-ID: <77858cf00a24057d0162c69af4a79308fb739ea8.camel@HansenPartnership.com>
Subject: Re: [PATCH v2 24/32] KEYS: trusted: Verify embedded TPMKey policies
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
Date: Mon, 14 Dec 2026 13:12:32 -0500
In-Reply-To: <20261214021420.1799762-25-jarkko@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
	 <20261214021420.1799762-25-jarkko@kernel.org>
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
[...]

> +	if (cmd->code =3D=3D TPM2_CC_POLICY_PASSWORD)
> +		code =3D cpu_to_be32(TPM2_CC_POLICY_AUTH_VALUE);
[...]
> +	case TPM2_CC_POLICY_AUTH_VALUE:
> +		if (cmd->len)
> +			return -EINVAL;
> +		policy->auth_mode =3D TPM2_POLICY_AUTH_VALUE;
> +		break;
> +	case TPM2_CC_POLICY_PASSWORD:
> +		if (cmd->len)
> +			return -EINVAL;
> +		if (IS_ENABLED(CONFIG_TCG_TPM2_HMAC))
> +			return -EOPNOTSUPP;
> +		policy->auth_mode =3D TPM2_POLICY_AUTH_PASSWORD;
> +		break;

There's a confusion here which seems to permeate the patches.  I
thought I covered it in section 4.3.1 of the key spec:

https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#section-4.=
3.1

TPM2_CC_POLICY_PASSWORD isn't a legal value for a TPMKey ASN.1 policy.
The value is always TPM_CC_POLICY_AUTH_VALUE because that's what the
policy must hash.  When that does appear in the policy, it's an
implementation choice what actual policy command code to use because
that depends on whether the implementation is using HMAC or simple
passwords.

In reality, since using policy costs way more than doing HMAC, usually
a policy implementation is always using HMACs so there's no real
choice.  This could be realised, with quite a bit of simplification, in
the current code simply by making policy processing depend on
CONFIG_TCG_HMAC, then you wouldn't need to thread the variable that
sort of represents are we doing HMAC but seems to not quite reflect
this in all cases leading to a couple of apparent bugs.

Regards,

James
