Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814684;
	b=vXcOmrYzWY/nyrN5NLEVuT8Sg5bKpuSQEQiXXH4B6HsmhmD9nU/i1AZMIcBUPNyUl3sS
	 VVfaEMYHzjsBUxO3DvWWPx/BwBtCwoVRIqnkCW7S1MZ0eo0VRvAPD5kve0KdzP2/fWxl8
	 ACGHWuB+DyOv3mLwdnYEFWgeXFtrZfBiAkE8bs8U9SskigCQJxcOAsKHv4Smd+4z/i5l6
	 Ocv6SKg4wkegq7u6O+jC9c8HmclQ8z1Au/lqfrmZCUmym1aAu+6qHfnfZIgYcXJfKn3du
	 /jIFB6GqeeCIbhCoWA02aGx1FK8rxfs96p1XWE1QZrE+ZbU2nHZmSdukXpvyM4dcQbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hh3Muc97m3VHansU+0OtUKUfIJu6kKA3tJMMoxZHe3o=;
	b=EjTmPiGBL7bM0YG7NtxmOHibURyZ2idG7Y4htTSnpapet2DwSfMjF32J8f5rKbLQu8qE
	 IvKr71xP/WcXZ/YBypHeQv1SV0HvVi/5oimWwoX9u2TA7SbjWykl6c2aJil74jJabSpqm
	 KfD/uaroRfhkZNn2d36nC7TXPFj+7G5yrrffptaipeYe9ty5LoWzY6PxTsSC2XoWyFQlr
	 KpvtlYhNtMA2JjWT616OCIJpLpz2b9RZSZWWcPJVR2m884jqM5Xw5YYZn81lI90VPOmSk
	 XWjQD6G04aLzpFBR6yPtbbPZIdXq8qnz3WUFRf0QTXPqzKog/0vLQkPEBFk3LPWdeJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0kiBN26;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12C4606A334
	for <keyrings@vger.kernel.org>; Wed,  9 Dec 2026 11:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C12C4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0kiBN26
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so5663841fa.1
        for <keyrings@vger.kernel.org>; Wed, 09 Dec 2026 03:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814682; x=1797419482; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hh3Muc97m3VHansU+0OtUKUfIJu6kKA3tJMMoxZHe3o=;
        b=L0kiBN26/FEZk3Hn6J2euOx8HHTpvvusvNMLO9hsYRDB17GHD1SqpkgHvDU3Y6RY/4
         x2+9ihiAG/gLec4XKIVItCIC4UTMnf7gx/L5UjgG/EcEdanIYI4StMescaik8kTW4620
         oBmwOc51R7XZ+S/nxoqzFDWCQ7EnUgSLy4M03mU42Y4z6WwxDfeoRs2f+8uQhc/0yqfU
         QoHNanPjcFrmhd0WZiZdvjrt7bm38mqEhdKI3lpwNPJoHu597YJRvzpz3PF2yqIaXMsA
         V1eo1YEirl07vL3ZqBNcVi4oRsWqlnoxxT+4UHL7Y/VbS2brGfTDxlBU8BhsfzBmRu+/
         guZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814682; x=1797419482;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hh3Muc97m3VHansU+0OtUKUfIJu6kKA3tJMMoxZHe3o=;
        b=Go7gPBzX+moAEaaEKUkS72D92jj89uCx1HhammLgA8V/ztRRMuTM/TCV8/DQ0wUqXI
         kvioQjzRfpJv9BPh0siVMojvS60vc/ax/Fw7Vqa5SwEXMHHvHtZcxWU4frhWIPA2beQb
         0ly7IsEBjHdWL2GHnMscUSBl3LuOxcn3i/sD3TOeV8VjGQKkYvzUSV3wz0TBK5WHSS2T
         v6mEhlUPHXXYCdX4Qtzr0GJrUKMHLcW1A1/6qdrVlovhNjiKpQLrXdBpzNr71MU+99rB
         NNcpXWdYmJLjzlgclin5rB+3/SEzCb+j4nF+tiAGYgscqxW1y9/EvwQX862XO+rhLg2o
         gcBA==
X-Forwarded-Encrypted: i=1; AL+hErFd5oTwbVDP+3KRrpUsPq0kyo6WZvciRXD5/OLC7htqykKmG/Iyi5lrNAZwXQ5byfE9b8RuiH1y7A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFLWGETGRqP/sYzRffGeiHnDUmTSpttMm3/nDd3X2DD0i0d3vNn
	usA1HhmdnJrjFkqf3ybrePJY/LqEkMbxZA9YcY1lB6vAraREI9yOIPTH
X-Gm-Gg: AZFdTZc/aYQcu5BVPxI6eLa+Ky2dkdk6+C6z7y5eHtomrAn40FLBLGBejrEjuOJeYuE
	4BCwsqSHdClxbVPJRy4ttc57jp9hQ4hcTvYbEa9gTulhZ99elKrMLJq+V1PhhU709mvplbBOMHx
	oqesjDQk6lbI/c70XfECZ7VWnMr5cHyU19pSjLIOxjfQrcdCELB7KXaVrQBWb24DUUCw5vinVqN
	myNGKifIwzyuG0PvOs9BDGHRyy16b6AoxNiudefp0Nqgojq94VbaxWWrG4nIPJLf11l9kP4OIEg
	ODdIys/tLFj+ZqTZoWPqzwtYHvvnxnYUdSSc1liZwhELH4UiBpvaXD7eZJs1hzh10L/MpgDhBJa
	HbG9Wp+VmgS847bk1CP6K/J64XAOOotOYC1Db+DtGmNDLc4F0SNzVppO0oOkrNmRmkLINy63opR
	fyFfjuACrL7ysiSJUcsgNhyT9kP/KVAcvNaxtQ8OjbQEiJ4Az/Pas0odqncJCryKs3bxYIbRhst
	qOs7u3CpSPkYb9S/QcchvzUO96qHdPrn7FrGm+nhzCUNp9IjVR/ocdZijKsaUKgjFEWrWDt6Yns
	jSV7rtZFsfbOasSQnMgdu2GP+uxwriHxCOybokiyijryW41uAu9yqcigwBTPuvqmq/ZFKg==
X-Received: by 2002:a05:6512:308e:b0:5c3:a326:5e70 with SMTP id 2adb3069b0e04-5c3b4ba7d24mr685520e87.11.1796814681737;
        Wed, 09 Dec 2026 03:11:21 -0800 (PST)
Received: from fedora.domain.name ([217.218.153.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4595e4dsm484037e87.26.2026.12.09.03.11.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:11:21 -0800 (PST)
From: Muhammad Mahdi Amirpour <ampr.mhd@gmail.com>
To: dhowells@redhat.com
Cc: linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	bolyki@bolyki.eu
Subject: Re: [PATCH v2] pkcs7: Return -EOPNOTSUPP for data-taking algorithms in pkcs7_get_digest()
Date: Wed,  9 Dec 2026 14:40:53 +0330
Message-ID: <20261209111108.136545-1-ampr.mhd@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261106200423.37769-1-ampr.mhd@gmail.com>
References: <20261106200423.37769-1-ampr.mhd@gmail.com>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I have now independently reproduced the stack-corruption issue on
mainline commit 0fbf78feb38a (7.4-rc5) using UML, GCC 16.2.1 and
OpenSSL 3.5.9.

I generated a harmless test module signed with ML-DSA-65. Its CMS
signature verifies successfully with OpenSSL. The CMS signed
attributes contain a custom 600-byte OCTET STRING attribute.

With temporary diagnostic instrumentation immediately before the
memcpy() in ima_eventdigest_init_common(), I observed:

    digestsize=735
    buffer_size=201
    offset=8

The following operation therefore writes 735 bytes into a 201-byte
stack buffer, starting at offset 8. The UML kernel subsequently
panics in ima_eventdigest_init_common(). Register and stack contents
contain repeated 0x4141414141414141 values from the test attribute.

The guest was booted with:

    ima_policy=tcb|secure_boot ima_template=ima-modsig

The test module was submitted using finit_module() inside UML.

The build had CONFIG_KASAN=y, CONFIG_KASAN_GENERIC=y and
CONFIG_KASAN_STACK=y enabled. However, this particular GCC 16 UML
run did not produce a KASAN diagnostic; I am reporting it as a
reproduced stack-corruption crash, not as an independent KASAN report.

The custom attribute produces a "PKCS7: Unknown OID" message, but
execution continues to the vulnerable IMA digest-copy path.

I can provide the complete reproducer source, signing helper,
module source, build and boot commands, and full kernel log privately
to maintainers. I have not attached binaries or private signing keys.

Regarding attribution: my November 6 v2 patch identified the
underlying incorrect digest handling for data-taking algorithms.
György Bolyki subsequently independently identified and demonstrated
the stack-overflow impact with a KASAN reproducer.

If the final fix uses a different implementation, I would appreciate
an appropriate Reported-by attribution for my original PKCS#7
finding, while also preserving György's attribution for the
stack-overflow report and KASAN reproduction.

I have read the proposed messageDigest-based approach and am happy
to help validate the final implementation.

Thanks,

Muhammad Mahdi Amirpour
