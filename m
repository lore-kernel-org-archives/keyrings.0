Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384190;
	b=WXQd4fyzhWK6lGZGIUP6RAgY2x3LX8CrxBzZzuJOguTKJwIluB/IKpdd6byRr5WzzIqW
	 HY4XHs3BEtsxayosz3mM+ZFmFSZcq17yAMwQl4wMEMzvfdNJy5zHJZE+hadJSG+RMP3Hw
	 7cp0MyDx7zhSiEwRqd+r02c7RdQCG0jdY0n4BWbwq4x8ZbbiwgqNd4ThGCjlNMQgrYT/s
	 px7Y3NJ1ngwLfs88CaJ6gLPJwRyED/Zi5ZkkGz4WEazF9fVXS7huLhTiIIJScVVmxDBy8
	 cSG4kwm5R0bCHNL8tGi8lY2TIyNJdyniq6CrVzfgeb+ZONxHpbuat3NYSE2jy3oHibw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xkIu1PdliN+vv4AclyDoMhyjeNDKC9JR6qQT+op9LaY=;
	b=nI5yJWnw3HwI9vzzpKesn042xlCSIS9t00REX/Zz3LHJdDFmT6ekyeDR7PZDH7eVHB3m
	 su/Lrt46YMUWwQqXB9uGBiEFVfxij5iJUDe2yFC/ScsU8ikqVRASZsLWqr5aBSiWlbbe9
	 GrLjJ3rXBNkKLHSM7+lpw11wzpcquUtcZ84gHZgV4QGoacjh9OMclWunurBngpbYzBkvR
	 IH/JeoABzzCmaA57ZeTvkalN9bMVXTmxH3A58/Xos7094Jt+VzIDsvEhsYxOlWcktFHz2
	 WkoWRjQnj+6pKhJQyJaTJqUXpXVhMQNxTi94/JPtGPaP9xq2xf6BoXpeCIr66q8FJ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=BOKNfR7W;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A73606A32C
	for <keyrings@vger.kernel.org>; Fri,  4 Dec 2026 11:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A73606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=BOKNfR7W
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a357b1c649so469398f8f.3
        for <keyrings@vger.kernel.org>; Fri, 04 Dec 2026 03:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796384188; x=1796988988; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xkIu1PdliN+vv4AclyDoMhyjeNDKC9JR6qQT+op9LaY=;
        b=BOKNfR7WgMqacekyvxmqUP5u33w4zbgi/AeaqcmtxycUKMhRnU3Fn+WGSNrg03GeVu
         B/yYDyUU53EMbNcKg/AkzBmcKr61dxalxbpqwISXIUs7aJ4PNZtf7hIDtzSKqRjGrkYB
         RERwEeGuPhjnTA66epi5leETETXXeMl4CjrJL9I5qmlydTHeM+UzYUKVzlfgMaSFy3u5
         qv6PAuAh0H1qv5Q4prwkr/lScI68YUg92TpwQmwKSWAeVBpqtJjaLP9CojUKY8KRLbRz
         4oPbabORTAiJw7HBHhyAcQyxRkWAF4yaegugvlhEUTjjlpXysaGeoWymf90FbStxL8my
         Sp3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384188; x=1796988988;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkIu1PdliN+vv4AclyDoMhyjeNDKC9JR6qQT+op9LaY=;
        b=hdb1VSjvSanHsAnXwIBIahxy1fPVDLvsWNmbBRV3ajMVZB9L7C3zx/63sh+QcWM8P5
         gpBRiy0ZguU0HXZcXVy110lp94HEP1zcbM87AhmJCN3dCHl1iI5eIWcrxFUBp5yf9oIZ
         3jmY7FZCGd3cFKayHys6ab/zlO8t8FzzP9GtZdRDIoXKGm1lQ9OCvwQXkWgi52Uo7TNl
         J32TrTGr6Lf3Nd/pWwXtN1bDaWuewKb+8ilNj+ycvY+XJ2o/RUbPJiGVGKbROiY2CUO2
         V0gfrbM0H9T3zAJ6nRXPMotMZs8eJVsdU36y6dWrNBkjAKGMZOb3fWiLNU6IhkA8NmDh
         zbFw==
X-Forwarded-Encrypted: i=1; AL+hErG6yiI5r2wdIU8di+jtGEYJwt1m40+rHel4pmKLw0Y2H/cp2/bRdbST8usk1kpOFzBUyEFt9/m+8A==@vger.kernel.org
X-Gm-Message-State: APuU4Z8/XMX9whZD6c4IZG0I/P/AWWbjRLSl5O6Dsr1V625qxtfGVAbR
	YRq1cRN80vQ+44xIFIq8zcJB8z1V0KYUnASo3zkK4Fp6QggBPLqQc6mEdxwodNSCO/aUqMzblJr
	YeZSFxm4bgW2o
X-Gm-Gg: AZFdTZdo9zb+dBax3byiIkAIb+2+1GXfZNaPoCfBTk1W0Oe32L0EwOtwneSZ5k/l0eR
	5446OknXYis82Yrcjr1aQ0MEl742UQEebemfmQgRfwG0Oap2bksouEaWWfW9KgrLMS5U530AkPh
	lHfF0aSrXtjx42pwHpOm8Gg0cjM3c+bJiiU+AAlhkolqNu/T73wDdgkohEcynI7Z4sBM/OK6zPI
	XcrWpuCjQ3tkqjAu0AyDTJc84fq86w8iFAwgVDILuE1ssiKXa/e44Ek02uj8DQRlNRLSHhUm3UI
	XOYF7Aukexvr6pdlehfcyPG9B1v0qApu1o8gRgmQaGaYvIXNquzYYRqsi/H/wn6QbrJhbRNUU32
	y/xtqinZxzDz6FyAO98HkvDYU1Lj5oxtTJxOT0M1ZxkCGLcwXPSgVrlmi9ZUESMNPYB0u9Wz3qI
	ZaFUfqakNzpMQIUL9ktoGCia2Py1MVm6/TIwSbS+BoYkSg+6oYiMqa181uWiFAaotBLndx01e5Q
	X9m8/4KVKceuJGcevhcbNNK4xvruZnt9Toyf6F6/GUQCORzNgdZHkPFtGD7S6wMLuB5GvvYbKkU
	r5deXahvw+0Tl4ubRw==
X-Received: by 2002:a05:6000:2310:b0:4a9:4dfa:c150 with SMTP id ffacd0b85a97d-4d1ea1d5f3amr3498312f8f.33.1796384188350;
        Fri, 04 Dec 2026 03:36:28 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0f6sm3827752f8f.31.2026.12.04.03.36.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:36:27 -0800 (PST)
Date: Fri, 4 Dec 2026 14:36:24 +0300
From: Dan Carpenter <dan@pereq.eu>
To: sashiko-reviews@lists.linux.dev
Cc: Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Joy Latten <latten@austin.ibm.com>,
	David Howells <dhowells@redhat.com>,
	Robbie Harwood <rharwood@redhat.com>,
	Vivek Goyal <vgoyal@redhat.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-crypto@vger.kernel.org, keyrings@vger.kernel.org
Subject: Re: [PATCH 4/4] crypto: asymmetric_keys - Print the correct offset
 in a debug message
Message-ID: <axKluHb6KbEVHZre@stanley.mountain>
References: <20261204-crypto_trivial-v1-0-9e0865f6d9ff@pereq.eu>
 <20261204-crypto_trivial-v1-4-9e0865f6d9ff@pereq.eu>
 <sashiko-outbox-249439@kernel.org>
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
In-Reply-To: <sashiko-outbox-249439@kernel.org>

On Fri, Dec 04, 2026 at 08:52:20AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] crypto: off-by-hdrlen debug offset in pkcs7_extract_cert()
> --
> 
> commit f0faf0419a12880593a89a85374f99bb1edc3463
> Author: Dan Carpenter <dan@pereq.eu>
> 
> crypto: asymmetric_keys - Print the correct offset in a debug message
> 
> This commit updates a pr_debug() call in pkcs7_extract_cert() to compute
> the logged offset from value instead of ctx.
> 
> > diff --git a/crypto/asymmetric_keys/pkcs7_parser.c b/crypto/asymmetric_keys/pkcs7_parser.c
> > index 7f00e45a33cf6..c5dd638a50fe4 100644
> > --- a/crypto/asymmetric_keys/pkcs7_parser.c
> > +++ b/crypto/asymmetric_keys/pkcs7_parser.c
> > @@ -445,7 +445,7 @@ int pkcs7_extract_cert(void *context, size_t hdrlen,
> >  
> >  	if (tag != ((ASN1_UNIV << 6) | ASN1_CONS_BIT | ASN1_SEQ)) {
> >  		pr_debug("Cert began with tag %02x at %lu\n",
> > -			 tag, (unsigned long)ctx - ctx->data);
> > +			 tag, (unsigned long)value - ctx->data);
> >  		return -EBADMSG;
> >  	}
> 
> [Severity: Low]
> Should this subtract hdrlen from value when computing the offset?
> 
> asn1_ber_decoder() advances past the tag and length header before invoking
> the action, so value points to the payload rather than the tag byte, as
> shown right below where value is adjusted by hdrlen for x509_cert_parse().
> The debug message therefore logs an offset hdrlen bytes past the tag.
> 

Sashiko is correct.  It should be
"(unsigned long)value - hdrlen - ctx->data".  I copy and pasted bad code.
I'll fix the other code too:

Old: PKCS7: Unknown OID: [39] 1.2.3.4
     PKCS7: Cert began with tag 04 at 311626400

New: PKCS7: Unknown OID: [37] 1.2.3.4
     PKCS7: Cert began with tag 04 at 57

regards,
dan carpenter
