Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797071051;
	b=AmItSn3sAE4bXks917u0pRCqXQSz3EdhUr/d/DOrzF0+UEBvnwOXMKGIVBjoy1mUqelh
	 BGr8Mc4WxYigYIQDkDhlO40qCX1RyVGvZrw84a0TYkp0kGrk6MC3Sx1ih+sARQeaLyrrn
	 lo2IampC6yXr/euyIC4O/BVAmix7kUaUa3NatRU8lOn5jJ6gtPiJIIJLIPA9WXCExsBKo
	 /nPKMoLz8J59c0l999wy9yvbAL6kbQQrIyh91Gr9+PbArsxE6b3YfDgGJL31TJA58uQL1
	 rZ5vCN03AArcA0sMbZH0Y8VPqgiv4yY1mFZY+0Q+ymRUTgP+ccKsmPLaTnZVNsZczRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zvmYaL/6v6uoIUoFUPgcYuZAV6a/iy2+gdjsbrerPXY=;
	b=LvpmgL7zjRimc2fU8SAOgC+D1X54ANJPwf1etIyhG70pNHQ7WhPGEsKHaI8EoEugBm4g
	 9jOjyEo2/yqN0yGbQnCWv5If26l7wfySijYBJrmIgj9nkszI92bnIbC6Ug/P/Ct+uhaTk
	 blwpQf0WhHT/VoFMua2xMo35OkM3mdJYvlnt1RBcyQ9yPe8jg/J//bA7YU1/OzYOXmujU
	 NYOMZtKJvpOf+RALDKP41CHt5iGtn/wxQwqw3vop8OZYEYZ3wkdtQjG1oYl/cd3I9ZQvu
	 VZJ7BpI92WZkm8I8TO4A2+RA/fIq5WcM4KYXzCZbhDFL5tFaJEJ0pYKHpN0qAt2xRFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bolyki.eu;
	spf=pass smtp.mailfrom=bolyki.eu;
	dkim=pass header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=w4M574lo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 596E7606A684
	for <keyrings@vger.kernel.org>; Sat, 12 Dec 2026 10:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 596E7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=w4M574lo
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67df3b1ca06so1811642d50.2
        for <keyrings@vger.kernel.org>; Sat, 12 Dec 2026 02:24:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797071050; cv=none;
        d=google.com; s=arc-20260327;
        b=fKYKkmgevJwkvVz/jJC/6gdmQnnYiqypo+UkQuoPDXEn/U6x81BBYRhoYTYkscQoZp
         rJ5Z+EW8wAZNV/BnTHNje/Vjeqbep/+BgwkTBxaPZi5ILZeVS2o7b2bzDvTTw0RnLGo/
         OykZqyAQgpDsBAz0N4RGo+BgxzSbYEBLWOPRg8VmYl7E3DOvX0h3B17YsrljNO4byfXF
         55tGfalpH3VaVbxVRFE0n0mZmwqE4/+q7Aj4sXc1mvu23I2fAH3gdywKjux+uGKM7syq
         zioyraKywIZxN/XyTXsVT3rcMByeQGd76MYOi0Do+QX8SCYtVqgrPxA8hJGatqoY5w0c
         fExA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=zvmYaL/6v6uoIUoFUPgcYuZAV6a/iy2+gdjsbrerPXY=;
        fh=4kFKCPqOAct98DFVHfFukKiOvSIb7Vc9ATo20OvbY4U=;
        b=pZ0xbZHda6Zg0FO+jKXj5mcxzaIgZCWcnm+QWaAO+nfyENmWyGpuChCu40bEjYFX0h
         NNlNk8ggNtYMQXsyXCS2I7ODpylinh0P+vixIEXtKFdvEUCBpHzipfWciP8FmMwgpuEk
         JK/55UUtGGokCCfY4c2aOln9FjZBfrDWMEPe/Yp0w7mw4RsIS8812M8Y8hmR9KKC3voO
         9s/USTx+dL/q9mf5RAmNL/qDaB4CBTVBdRLEqrgSd7Yt4Xf18WCcb/YdBOZ3ueXzC2RP
         23n/u1bXx8WbUCfPkZ6aUKg2Ns8dY8cL07PZStFHyGSpXBGU7ZRb3YHvWnYQIvyCI9Q9
         UCaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bolyki.eu; s=google; t=1797071050; x=1797675850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zvmYaL/6v6uoIUoFUPgcYuZAV6a/iy2+gdjsbrerPXY=;
        b=w4M574loplsjYI0WlCl2GaxgNjWeA9CS7Wl7GJUz1Mig38ZP0MsdqRLvKXxMfKpgwa
         D5wZcugSgqvLAV0y2MehU+3cGahGGUjvx7/D+hcUJRqZ5sXd0GdXLaCXEs0AN/3STFt3
         kUuxrIQXZcd05Wfuk+puvj7/zQzEMYRROffbaRBalyA3y5t495Tn/WNw08HLk4HvarNn
         Mxc9ozQZZDSi8Se4aWo1qklR39Z+FVD6IZmOv7AmL8HkJoweWtEffrKiMGb6dd0fC3tt
         IWG4F/SUR3OytK2vqMpvBNgcvNdqvxXbNnIpwluMQNgZgt7tvoGKTjNrNxGDaWLOrxyt
         Fahw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071050; x=1797675850;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zvmYaL/6v6uoIUoFUPgcYuZAV6a/iy2+gdjsbrerPXY=;
        b=rXsbaKPPjV2JykezN5AZqRn4UQCU+fMabC7m149w0VqAt5itUSgYDVBWU7rsRfCPB6
         vMkQoimIvMHhlt/2T1pmRjs8zihUEntE0h7L0qaH4iHqSkXpnPo5UhaSy4kjvrVAFoel
         j3AfqtGbkgIXkePMwawVg0QqHg4CxAYWuEMTpSp4G82konBxvZckkxC+drmy2K3qbFO7
         FSBEZIQKGihmnFksoruACA/Dv4X2cJbPHd+SB4uvVxuEfb/BsicBUOf13EG1xYXLzy3W
         fQTpDfRnoWvyOh9oIU7ajcDIcBaTdfuXIiGn9oRQNr+01VHfodiOO00lWgQAiditpWNE
         396Q==
X-Forwarded-Encrypted: i=1; AL+hErFs+JcSW8dPQJHzX78gB3lI9Bh4uLBqyatB8A69KiU9y+mvqxxgDjsadxwzy7HHGu060LqgKiUilg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFKY6hRRfSClGNuXm8Upy3V4JXXH3ZvAygVu2qL3HfJqckQtJsu
	FAjcFS1NDbJLujVuU6QxJPTFVzNaZ/HyNTQ2Dtg3Hg1pafSz/lWn49B6Y+euaFsDpaUo76rAWhf
	PbcphWojgTLQwRv4jrn1JejkhdLFsrsaOdOQPyoREXQ9Gf2Ve+eFPnc4mm4jr7w==
X-Gm-Gg: AZFdTZeRRom2EIgbEnan4m+yP19AEm+AatQffjYFjzoDY+mmq8aRsUzrJd8+szrbNrm
	d67LtYUhcrzUGmXl0ziuwNC46cNNNx1+cm2yBzK1Tydt9dD2j7dAHKhca+unmJp0J07IB78Y6Kq
	ZjvNiRIE6yT0bOjb78+R0EzwP0wnDHJ4A4R9uqaCDAqipdbVUWKyHFqhzK7KqKuagmeOKWbEhjc
	+IJjttaq2oHaM768n3uKY0ZUa+J/VY5Kx+uNRn7fzACq/0atNIN+9u7I3flwQRJeUPa+RxPy8ae
	VTYYbHA1kncrjYjsul6Ok2MbYQtBhGwXDBA0Z53KhCJQCz4PLRiPxaG49cL0Vc5r4rnM+4sNQBr
	zkztQtQPa9kz1gmTFBiOMT2hmEYijMPCkpUFOuLyYIyf7ST+xfT0JCRo99vMGzKdANd164CgZEG
	8cubWBlY15KfKuzl8tnC1486znLEgvvVe+d94fbQpsN+MlYmdyGpBgb5UyRF8=
X-Received: by 2002:a05:690e:11cc:b0:679:985a:3fc3 with SMTP id
 956f58d0204a3-68067e6698fmr135378d50.85.1797071050321; Sat, 12 Dec 2026
 02:24:10 -0800 (PST)
Received: from 726680399651 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 12 Dec 2026 05:24:08 -0500
From: =?UTF-8?Q?Gy=C3=B6rgy_Bolyki?= <bolyki@bolyki.eu>
In-Reply-To: <20261209111108.136545-1-ampr.mhd@gmail.com>
References: <20261106200423.37769-1-ampr.mhd@gmail.com> <20261209111108.136545-1-ampr.mhd@gmail.com>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 05:24:08 -0500
X-Gm-Features: Aa3M54riBkB-htOYoRMEkKuAPb_5Sb-L60D-GWEDofZkNOcH5vqAoIqQfARPgz0
Message-ID: <CADaX-_ZkQv=dyiaAbGpJa5q_bt1tTRCJNqxqAyHcvPPapEz3fA@mail.gmail.com>
Subject: Re: [PATCH v2] pkcs7: Return -EOPNOTSUPP for data-taking algorithms
 in pkcs7_get_digest()
To: ampr.mhd@gmail.com
Cc: dhowells@redhat.com, linux-integrity@vger.kernel.org, 
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Muhammad,

(Resending as plain text; my first copy was HTML and the lists dropped it.)

Thanks for reproducing it independently and for the detailed write-up;
your UML numbers match what I saw under KASAN.

On credit: your v2 found the wrong digest handling for data-taking
algorithms, my report covered the stack overflow it causes in
ima_eventdigest_init_common(). Reported-by for both of us on the final
fix is right, as I said on the list. The final call is David's.

Yes please on validation. Once David posts the messageDigest-based fix,
let's both run our reproducers against it and reply on the thread with
the results. If David wants your reproducer, sending it to him
privately makes sense; mine is available the same way.

Gy=C3=B6rgy
