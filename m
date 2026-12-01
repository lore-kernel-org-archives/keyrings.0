Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143018;
	b=CvaxxrqLTjB5SIDc7FMle7IoxtWBglD/3/H2sihBsd3aRAcFFlR5PABpt7ax3Q66OZl5
	 n5qs/tqKRk5NYgtkLAGpAupR00fdmBGtEN5nj7oE32DunFp+xlDHlgMsHYN+GSZSBo175
	 bNgdYfAcvQ7jD/HrDAqWPcinPWuCUK4nejefQoxksV5xypJFXNvhUXAoBCIMS5N6qEq0K
	 VXECfxdLJ/CLF5/UMOfUNPtfx7dEfcLDJbGqTWu5DZsqBKUHuGOttqDmgxcq3c3Ekc4nF
	 Tx8qd06O/BnAOv2XsunMfDezkAdoxdLwY2jpFDYRpq7t2WLhcSpLzqe+6q6LfHX4Wiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=46JlvAC0ZAluRFmIP1lMVPkanTuYrLQ1YtYXRdUHhvg=;
	b=eTuATJd8CFJHI6cSDRqAI0KU9YlqcsY1HaDpvzscnZ5G3WPahJEH4Hcn6VzyQPv/QCFv
	 lv7oZ2HfL2PcKck2Ira/2wbifxqFpvGFQvNV1rYdvOERFvH4PfptPI3m3ZrpHg4EJgwsC
	 UQKmPveoV8dN4ZMuGaEEGIfjBMRxn8pzhgvOEthLYf7ciAqR2Hx6PkZvMZrSmJ0JdoVd2
	 kt6JNy+bHYd6WAxde6mUQ7PVf8tNMZ57K+j0jO9PJEDKvt0JjXEk5nSfORI56k9Ty3H8I
	 bPaYPkTFk7V25gBqnACHdd3bvjgtFG264ZFvyqGvQxNaA0S+07KOAC0hqj093vuUT5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=WwJjXHUl;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED62606A320
	for <keyrings@vger.kernel.org>; Tue,  1 Dec 2026 16:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BED62606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=WwJjXHUl
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso10614261f8f.0
        for <keyrings@vger.kernel.org>; Tue, 01 Dec 2026 08:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796143016; x=1796747816; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=46JlvAC0ZAluRFmIP1lMVPkanTuYrLQ1YtYXRdUHhvg=;
        b=WwJjXHUlaY6RZckpsRkaT1A7TMmI4NWBuIykMoqy7PQh6Bz1lTF8y/HLHZBUSNd81f
         peRa59sdcgHrmTzyuicGqP4B6euTLHHGkVHfTlcpkbWXnpCFjtEwPOFfNnHK6WQgeVQQ
         obIOjQf8qi4J+GmpJucWig2WwM33syLN4UfIhT2iiHma0X2sT6lTZF7wZpPb85KD8Fz5
         NbVCrnnJyva0Wpp60TklCvUeZ+E7Bs3Bmz/hxIwUUOZuSe2McCdXVmQFiw1Awnn58JWc
         j1DAegCa16EEQz1JKnJiN/5y22p3B668CjWonzdY3qpxA7RiXzzxjbhqTAkWc4ZSPG4Q
         kmTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143016; x=1796747816;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=46JlvAC0ZAluRFmIP1lMVPkanTuYrLQ1YtYXRdUHhvg=;
        b=WdqqlSLfOLEnjjpwcVfmdcWVTtBLzTh94nnnOAlKsOc4sPSPUmLPRMYn0ByFVNv7F8
         qUpaZSw7Ag6h7HJ9g6cyt7LezPJvhfI2Tg3TgR2zabJiIQ3qrRP1g0o4ULeHXjgfEnIE
         ej28e9IM0GsYdd0c+5ygjIIsezrbgvLkFvdQuZ+u3my4caoCpRekJ9kstbc8Cm5lqRza
         ohz4UQkoNPUPGf3N2nWmUDsAS8xeCEP/7RVVKS7YkJHjFUbVTgqNI9m8SNc3IPy23NVH
         VPtLxcOwCXgxVLu0UwAkvV4vzdnPl3sNlIQi/tFxKY1DPHOLfh90Pt48YZCovPcMKVCg
         fysQ==
X-Forwarded-Encrypted: i=1; AL+hErFEVO1F0TRJohos5O7LDPyY2cm0rPtR6+80SrPFkiojKDKMMp2TK6e3GGgEpS3imTU5MnDHaaiz4g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/9bUAxAZXK7glcunC4CWxTIRSQNnW1FYVZ5mrTYMntegYVc5tM
	5o7NG1r5WBfE/5ui9uYeubpR2BhsWDL8yoVabqmYN6+9q3fjLRsXrx6p+WPmBg/0i6I=
X-Gm-Gg: AZFdTZegdAKzzi+/8g0+5Qn1ugvN0G/3xoaQHQf1XqX0jRj/p/yeIfEGcZucUrY3M7z
	bQbE/KdTVs7j4j4V8rPiVAUYwLE5QpUpDQR5adIprOj5Olz6aV9+nJ7WAtcbah4R3MhroifHlhA
	8xdK0YadDrmn9qTmnNMfmn146HBgPzWTFa5iXex3cJS4eggJEeNBkAAA/Wat1+ltsqDax6rs/OO
	oO2wAcdJ+zrbCG4gVHmHzIANvfUA8/Krw9NbL3/24pNOLXODQJSXOTqp5khTkqAHjtrfls+Hle+
	OcBPHcC/Vrb9z8swyWEzt+u4tPlm6SlXRyTgqWArkh4OS4rvwq0r2HnY45tH7xfpo2dJIXvajWE
	JvMTfDfAM1MdOXQvud9HpA5y2IeATSWDXgCa7krRHGdpkNUd+cR6cdc+4vsMqV/XPK7Ab/6VEvA
	dXe+eUZiIMEbq5gI4WJyu+Z//Yo2Dt/MAYjTMHj9gdJzFqHNNHCg2MNDpPM8fBHDvRAmjwe5PYO
	62gBW/yEWximf1TDyJ9FAunI09TarSrpwTS8fO6Jph6uTAlWPhBle8MB+pbsEsUMjePZB2r9pYt
	rihL6ZWz0S3xtg6YuwffSqw7UQHObE2wTW0vXTI=
X-Received: by 2002:a05:6000:26cb:b0:4ac:f59:60de with SMTP id ffacd0b85a97d-4ac0f596109mr82673380f8f.18.1796143015949;
        Tue, 01 Dec 2026 08:36:55 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm82348869f8f.14.2026.12.01.08.36.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:36:55 -0800 (PST)
Date: Tue, 1 Dec 2026 19:36:51 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>,
	Ignat Korchagin <ignat@linux.win>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org
Subject: Re: [PATCH 4/5] pkcs7: Reset the signer identifier fields and check
 them
Message-ID: <aw73owig1ADRB_iF@stanley.mountain>
References: <20261201-pkcs7-v1-0-ace9edcd1a53@pereq.eu>
 <20261201-pkcs7-v1-4-ace9edcd1a53@pereq.eu>
 <aw71FjQrrlN-NhrD@kernel.org>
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
In-Reply-To: <aw71FjQrrlN-NhrD@kernel.org>

On Tue, Dec 01, 2026 at 06:25:58PM +0200, Jarkko Sakkinen wrote:
> On Tue, Dec 01, 2026 at 11:22:30AM +0300, Dan Carpenter wrote:
> > This bug isn't very serious.
> 
> Why I need to think about this?
> 

It's the same as patch 3.  You shouldn't re-use garbage data left
from the previous call even though the result ends up being the same
either way.

regards,
dan carpenter

