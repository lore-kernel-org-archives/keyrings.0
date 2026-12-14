Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280247;
	b=NtsRTPCAdpcLXx5UDDJHyA2MUzesz/sGk4h9iN1IjvI2UkKMEg4DMaDny58gXVwjHKO+
	 oSlzn95uH5gjXW2BShLtM43mu/YIoq0He7NpALKlrZg6xWSuinym4Or1T8ujIUzd2eR3m
	 rcRhUgvMBCe83kEkN3Z1rGxZ0Yz5Mgf66gOmY+B4F7COaGylbRx54pym376o46YXR5QNk
	 2jniV2Vfh4TTtmO1z4ndPES63k5drsOj6B+wR1xe0Q0lDJZzGWQi3XRD5x+riFRWYapQy
	 xASKrgF8tsEpyt5fJlBZl3rKTb4TqkkTAuzYHntaMTXZJS6Hn4cCMCnFtZgbfb8xang==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280247;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iQW5WbZNBCF3p+7CQ472RSRDLVMlv/6OkqYy1D1OT9w=;
	b=SOQwBUhg2+2Ttwps5dhmvZ1GJb9uR0ETz+VXfsxn3yZy9NMBwU2XrczXXLEFU3ojvUk0
	 o11nsfBwYLPIyouj4JB4n77ScybnX7gaftpNNx+E66k/aFAcn9yOgq4PlNXlNEUG6qrwU
	 sk2t73bE9BTlAnNelYXhKjRzaf5LX+NwxAqmzxsY9t5br4pkKoB6teJvBM947/8bsdnsr
	 Y4/8t2J71Q41LTTy172ONjeCGxEBTqU1C4bvgPdzGulEz/IQKv2VSjJDaYf07fCZ3Q3bo
	 Gt5GFncySc8BF7KiHzRGOtl1fT+Q2B34Ovk+FUW5plt5AhYi/NHr7IxgqjSD0MZs71Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KMTdJMwR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 39FF0606A327;
	Mon, 14 Dec 2026 20:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KMTdJMwR
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 176CE1F01564;
	Mon, 14 Dec 2026 20:30:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280246;
	bh=iQW5WbZNBCF3p+7CQ472RSRDLVMlv/6OkqYy1D1OT9w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KMTdJMwR23esSYpaoyWoWmOdu3CNPa83KuJ6i8Klgtw+tHsQ5pSKyn0ikRPAk8lMy
	 FWpS4jrk4Hxv/g1p7cu0MLs2/PESpcpC9A3FtC5IUJI2xsirOwvfsb/uNsG/hzL/y6
	 brYVzhX1kjMgC0mllmyLKCG9oi02kWtlANavkMQ+uxhagXy1Y3i9VFFf4Qptfoc4e6
	 VU1n0ByAq9BRaxLkGMJG0bVLh2VXrCCnIz8x4KyrGmdgkjQe8yFR9girhTb0V9QQ9u
	 n6eNru/BKPOz7/QUsxL9rwE0Vv4cs9igZRIs0u11m1g76zUSyohmTmTrkVIU5yzjG6
	 13hFdt5FpkMQQ==
Date: Mon, 14 Dec 2026 22:30:42 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Cc: keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Alec Brown <alec.r.brown@oracle.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	"Daniel P. Smith" <dpsmith@apertussolutions.com>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	James Morris <jmorris@namei.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Jonathan McDowell <noodles@meta.com>,
	Justin Stitt <justinstitt@google.com>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Ross Philipson <ross.philipson@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH v2 24/32] KEYS: trusted: Verify embedded TPMKey policies
Message-ID: <ayBR8pWTuUMz_qCE@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
 <20261214021420.1799762-25-jarkko@kernel.org>
 <77858cf00a24057d0162c69af4a79308fb739ea8.camel@HansenPartnership.com>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <77858cf00a24057d0162c69af4a79308fb739ea8.camel@HansenPartnership.com>

On Mon, Dec 14, 2026 at 01:12:32PM -0500, James Bottomley wrote:
> On Mon, 2026-12-14 at 04:14 +0200, Jarkko Sakkinen wrote:
> [...]
> 
> > +	if (cmd->code == TPM2_CC_POLICY_PASSWORD)
> > +		code = cpu_to_be32(TPM2_CC_POLICY_AUTH_VALUE);
> [...]
> > +	case TPM2_CC_POLICY_AUTH_VALUE:
> > +		if (cmd->len)
> > +			return -EINVAL;
> > +		policy->auth_mode = TPM2_POLICY_AUTH_VALUE;
> > +		break;
> > +	case TPM2_CC_POLICY_PASSWORD:
> > +		if (cmd->len)
> > +			return -EINVAL;
> > +		if (IS_ENABLED(CONFIG_TCG_TPM2_HMAC))
> > +			return -EOPNOTSUPP;
> > +		policy->auth_mode = TPM2_POLICY_AUTH_PASSWORD;
> > +		break;
> 
> There's a confusion here which seems to permeate the patches.  I
> thought I covered it in section 4.3.1 of the key spec:
> 
> https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#section-4.3.1
> 
> TPM2_CC_POLICY_PASSWORD isn't a legal value for a TPMKey ASN.1 policy.
> The value is always TPM_CC_POLICY_AUTH_VALUE because that's what the
> policy must hash.  When that does appear in the policy, it's an
> implementation choice what actual policy command code to use because
> that depends on whether the implementation is using HMAC or simple
> passwords.
> 
> In reality, since using policy costs way more than doing HMAC, usually
> a policy implementation is always using HMACs so there's no real
> choice.  This could be realised, with quite a bit of simplification, in
> the current code simply by making policy processing depend on
> CONFIG_TCG_HMAC, then you wouldn't need to thread the variable that
> sort of represents are we doing HMAC but seems to not quite reflect
> this in all cases leading to a couple of apparent bugs.

Agreed, thanks.

> 
> Regards,
> 
> James

Br, Jarkko

