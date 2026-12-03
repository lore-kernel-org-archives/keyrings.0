Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285006;
	b=wjWQJuYNxor+h22ZiKtG0Z9T48ONnjet72P2T0d7mO+sllqMvcUHiQgqMuNd0wvQHU68
	 SWraaRJgzoNbb9L+WhBbNNRH6WLbAxPy3Y7A2p2uJGO2YnzVdasVgijWqlpW7RJ3kqxCU
	 YLNxfSoDsGYQoe+LWnSk1NxziHzA9FxvM6+H1tPY0d80XCbbz+Xz7pYCuUesIQYVDlvFY
	 73TcDGtA7W5AOIJ9eu9f4d8Cm3QN5Q+K0OKHFJcjKkzEOuKJD5nPxVmKHtVPmxmBTfzK1
	 i8fUEXbON8zYX8LngrhUHHLkHvdbMhZBNn2x6Y2kpnE0iY1pPtcckqZd/wHQT4vcBKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mDSnLYbme33YIR8ZYcaKfawWgilszP97sD8uGpqETnM=;
	b=5IGJ2Z1laDqJx9FK6ukkP3qyIpVqnS2NFCLyfqrejL98bRq/fuPev8qOJPSzmmno4COv
	 PM9ecdt0pTH6bnvymonqEmgWjEyhXQ2lLAjhMEpIh+eYdvvTkL6cu639aRmSj8oMXIWQb
	 tXVlyNGfezImrbRHpkW1MJzHwMYIRO5tH/QVUdnUpKldb40cw5HDMdRjgRJJFotOQtIhv
	 7SpWwrVucX4OpdgtzJAF8+DwCi3fl+6wtWJvcNTCnLU+oqWfEx3yx1pAQOzqbFVroISd8
	 7Ew0U7xAMay9B56VjtAF43M+kINf08jdYDPuS62kwC7jfkh/Keuy5orec0/MCIWj1cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=RDHD5GHf;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969AD606A322
	for <keyrings@vger.kernel.org>; Thu,  3 Dec 2026 08:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 969AD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=RDHD5GHf
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a358881793so7475568f8f.0
        for <keyrings@vger.kernel.org>; Thu, 03 Dec 2026 00:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796285004; x=1796889804; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mDSnLYbme33YIR8ZYcaKfawWgilszP97sD8uGpqETnM=;
        b=RDHD5GHfzrH2JBc0Hq4Qvv2xtc5k5oSMlnYyn+s1Xyi5PCLtbsb+3fHsGUVV5x1wGa
         pxcC+edbEg3wni3DLuMlHp/roDhmZys71DP6Rmf9Hk4KdnRVoxm1ry82DP9vxvzLqX+i
         gUlsz5UvEUdWR6Dd+yYJRxre15Cpso3mKyKZVChW7zyjTVJhMnrJbB8Waf/SfVCN8di7
         4oAECsyd+/3nvZfEiOJTOHbuYV6ojP5Nd5pBsRWVPvy28RpUSTUFuE33gSe/ehTnMJKP
         ewEoLFcIMbX5s7I0VvqL4t+rQHrBF+bJqUKM/QB6SWu0SoPcX48KUGmitsKKvcYjgIBv
         UZgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796285004; x=1796889804;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mDSnLYbme33YIR8ZYcaKfawWgilszP97sD8uGpqETnM=;
        b=ns2GHtx7tIevwzxqj4tIGLeN3TmpuCGS+bZQrbj1Zhr1AaMQuapHmCVjkEX3xaqaaD
         JnTA8eNKLdpIWv8y0N2+sNslFkipCQAkl5mPMBWL9z0kPwAgazTwXfPDZRdCbvOwF1LX
         A7FrocpCPCK32S1XFDb0CRkQALaSi0dHAs50cObk8Q+jZi9uZThDDFPEh2/I3zE83jg2
         UCquOErBXh/2KK/TuVSLxlRMl2IZilL60asdnK+P+AjGw1VIiqprOz5AXphtemTBYxdh
         HmHvLoedxvvwx/cCR/YcF6eNsKrlkIOIEoq0APi3JJLcBXyyzx6xZtRLNYeftQSqednJ
         a5/A==
X-Forwarded-Encrypted: i=1; AL+hErGrWWGZbR45zLHrAAUnklkaucqRukIrzCT+SWUjABbjhCayXVLsCpXgKl8AxZkGYDmU3y+khpcE+w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+gwXRfaIrjXTFrEyHMjxOdGNyWOvH3v43dDYlrpJxNWjcxdOwb
	p+z0B0aVjB5p+VT/+P2+eptP5PYW26SpAe0pZ3GBmrLFJpl7DTMmETEMrIbUjuSet8o=
X-Gm-Gg: AZFdTZckdzs5mJFLlqOqcUX1EkRck3a59g897SOBsUoVnyWX2VTGvqi6GwSWMOeTkDe
	Snavar3Arx6AGl32Fje281t0Y97jkqkZafnbGRSVhO5Aw6Ej9UAqk59IsIEfVYZW29d4aM+ubyx
	44PvvsJSWLWt+VdqsbR1jC9CpU/Spx7V30RDBwg63z+segw/oPIM1ajMjOwf1AP1hVTYctozA3n
	w4Y9YdobP6F3774UpGTxjqRQaXCEIi4IdrLIt/gtF01YDBPb6j0R1oEh3c4YyVYB+29XE3eI5HP
	m1X1tRUr6JcDELVLjmfs1VL4K1NE4EhEZz1tFYEAY/pkU3YBcQxiYeb++IVxCfzEHKozpVff7of
	TtKMzjPI9B6ASaxBIQ6HPKdzl3pfMpLboEcqHHuAqFR0PeHBLuo9wrIHE/lGZYSEfY+omaAiOVh
	Xjz7Jk8+JiYbCleoohx5wwizWKmkiD1rjwyOC+wfvI9QKAMF5TNfcAXv5IewL9UxbDiYJSKzDCC
	B8ZB6UopYiuPhGmrtkGcJmemip270knHdKYNErQwZy4iuUi7g1zDs3stLiQdD+fP1Ia9s9V4956
	nBIWFku66LVcW+c81w==
X-Received: by 2002:a05:6000:2283:b0:4af:e519:cccc with SMTP id ffacd0b85a97d-4b546663d5bmr64578812f8f.12.1796285003895;
        Thu, 03 Dec 2026 00:03:23 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm78904620f8f.56.2026.12.03.00.03.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:03:23 -0800 (PST)
Date: Thu, 3 Dec 2026 11:03:19 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Fabrice Derepas <fabrice.derepas@canonical.com>
Cc: Ignat Korchagin <ignat@linux.win>, David Howells <dhowells@redhat.com>,
	Lukas Wunner <lukas@wunner.de>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>, keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] crypto: asymmetric_keys - bound PE section ranges in
 pefile_parse_binary
Message-ID: <axEiRyMvpdd9fN9Z@stanley.mountain>
References: <CAOs+rJW1QymCXkr8-mU4kwMFvznnC98CXVvZMRjqpXwjJutdtA@mail.gmail.com>
 <20260815114533.2171445-1-fabrice.derepas@canonical.com>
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
In-Reply-To: <20260815114533.2171445-1-fabrice.derepas@canonical.com>

On Sat, Aug 15, 2026 at 01:45:30PM +0200, Fabrice Derepas wrote:
> Since we are now centralising section-table sanity in pefile_parse_binary(),
> the natural fix is to reject n_sections == 0 there as well, e.g. by folding
> it into the existing bound:
> 
> 	if (ctx->n_sections == 0 ||
> 	    ctx->n_sections > (ctx->header_size - cursor) / sizeof(*sec))
> 		return -ELIBBAD;
> 
> A PE with zero sections is malformed (a signed kernel/EFI image always has
> at least one), so rejecting it at parse is safe and closes the
> ZERO_SIZE_PTR write too. I will include that in v3 and cover it in the KUnit
> case.
> 
> Do you prefer it folded into this patch, or kept as a separate fix for the
> canon[0] write? Either way I will respin as v3 with the KUnit case once you
> let me know.
> 

It's been a few months...  What's the status on this?

regards,
dan carpenter
