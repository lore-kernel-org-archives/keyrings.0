Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796757112;
	b=5k6r8nioAn5LIpyseoFj4npYge3e359x9MlIaOJr9gPjDAu0ydZBWFN2Q7pmMv/lhMhn
	 IR3s+WRKBAja99QmU1e4gyYM+ie40csR6XJHWqHjKb2ha8vGrGhumSUPwZkzJx6yKCrwy
	 YdQv9BjIOebe0vOkU2lzAEpEtP8CC5cTBL1+b1kiUGbwKuOGdRBaO+P840yGhvqHtLOOd
	 yCwYsRgs9DHjeefTpIpTiBcMKpTY04QzOizEoP6tdHmTmoXl90ZMY+RFqfNibxGZeNb58
	 ksdZ61nLo9gLcSDxrZmbY6AjEhXihrSCssmOK1zR9rCMrw1oFt+NY6dcJJMJ/sGtELA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=w5pH9WkZTTCNk2LVjRWLBRUtcJsFrUkv4PzbIi3z3qw=;
	b=G6LQEBvqHucOlkQluBQA5VTvDEo2EVT2ZskArjgMj5VuXmP417dxNFBgADm+6jHvyOdv
	 6IXrJnEKkweiJK3BbBay+12wPob6LbFW1hxDtm26SvfAEVk0DXNG1mT7fVbW4FJx5YV7W
	 DRuTqv+rdpT2ePMmfb+gutOapm3D1V0pFNes4LlfGxBrcZpnfCbKxSvF3SZirPPcVJq7O
	 9r2gjz+b/boyJQSnPFN1KSI89rp6839cXgAq+4IgUZVyh40C2T8eWcHqWASBwr0E+ypSR
	 fMECdIhDIa7XPpIIuIghQwk5v36J4+i6JBPvaAXsvWLXY/rteB9eexhSfGG+Q6yKJpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tBhK59ty;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8479C606A335
	for <keyrings@vger.kernel.org>; Tue,  8 Dec 2026 19:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8479C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tBhK59ty
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-9908c849564so18812241.3
        for <keyrings@vger.kernel.org>; Tue, 08 Dec 2026 11:11:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796757111; cv=none;
        d=google.com; s=arc-20260327;
        b=FHNeQuuLt7+jwX6jaF/PXbY1uG06XmwqvkTpc5YJ+5oQkcFIfBAgNxXlOFNgXr7NoP
         MXwiA4eMSbaAcHXISEIwRh2cHPzIJMmvVaagkxrgj3PC4qtl752m9y8niVVTbj9arSLG
         Bmhl57E2RYTEGpA/rMY1+Dasrip80KvdVcytKHF6t3RQSAcLyTEICn0+QdE/IxvEcTOF
         smTyuysJqbct5bwuqcCppWorS3gnZjsMBdgA7BZmxfKTShf5NLJKdcBtkP0uUu262Vsp
         LzPgnBewXHL3WhVPBTR36M7UssYECxHNe/GGn5FXmTnrPTJspElX+xhnQNGGtamHykIc
         sr/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=w5pH9WkZTTCNk2LVjRWLBRUtcJsFrUkv4PzbIi3z3qw=;
        fh=kwzDy+3dwRGRFF0Z63g4SkZhcge0KilxEMJCiXKAN8A=;
        b=BUpTqJeb63B5UE+9aQ4cL2zqyAFN6//bprXqtZ0pQtSFQn6AA7ogqaQnWFQSslmUT6
         oOsDX5fTOv79Ewczv0YWodiRzHC6l5RewEIw/J/V2ZanySHH3RafnOvHLofKM+zjPPzA
         C/42DdG7D3h2GLR1lUWdfBOqPa9BnBzfPafCfWZ2qbOm1KgQDeNJlDcK8ClFoKO6jkaD
         Q52aBj52vNHvkK/2C1V6V5RKYSn+jF5HKTA40trwzLUciqdAR9Y+Ji5vD+t6LIhBZMia
         ANIAqe2B8sAF6SZuzxFUAOBH3KBf6aWOeGgBj8Nj1JYVg6Vg6urV6R32/hVFNcxaUj9O
         YVLQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796757111; x=1797361911; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w5pH9WkZTTCNk2LVjRWLBRUtcJsFrUkv4PzbIi3z3qw=;
        b=tBhK59ty8Ftyy7yCcsCDah3Kvk2NCEKW6PjrvLGuSF5xE82qKtq/PcR3xyHEm29aQ7
         cyDHKJUIHVpC90BDVPPI+BsY6wWTUSvY/k/55O9J4Few9rhsBuk1Y5OW+JCNTR24XFGa
         6tzZ7MFoT5nrC8Ls/YbqewSc8ipiy07JAp7WgXo1BEBb8HqKPweWXkA6+80Jw4p+TB/2
         N3rvvIovV0UDPP4OWWgqme6pDOsaUyRaZcuUCpZZEHomEd1FPlXpK9eDZpEeug9hSCxo
         jWuqPsN5URSPpup6QZQL12aEtIBSU3CNISKLIjw8RrRtw76P3UXCz3jp2JzuB8rNkqFh
         9zZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757111; x=1797361911;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=w5pH9WkZTTCNk2LVjRWLBRUtcJsFrUkv4PzbIi3z3qw=;
        b=lX2LJLU+oNm9anProHxXXqYyWoP64ckip5vU3p/w/laoJeueMruaKxNdPWd3o3e05P
         p4wHr7EG3ryfM4sqIqGkhV5FGvzZ/fSAfG9JpvzZfgMuwu0MqatA+/HiT2Tkzg0GcOvP
         Qmoh+x9cd1/9Q+g7eC1JbzH55Il+Hc9TBkBmX2zTEyOyTPAg6RXlWwiOrI3E+cLiMjO0
         lOu3jW+iCpna8mXUbIZW/Flo43bNpU7PophDeQluuxB1EbrqUJm8JHY/CFgcKBOt1jwP
         Y92Z+/GILN7rqwsOUeQpFsbffMsCCrH9HiRVdY8rEd4BZOLkwvKcT08VOdnrutRGFZFr
         OpUg==
X-Gm-Message-State: AB4q+uHe8RnYfI+18ip/TeGzTr3diur96TvTbPF7nh5tr9Cep4ZGHgGr
	M/8NL5MoI55qA3jIyAGNejeapR9M9T8LRf7dxAkTT3DWLPXk7DF5A6Cm62vQDRlgIBWeN18NFB5
	mkYeowX3As1U8AP5CRlUtOu6UeC1hai6QUuRcsTG+Lw==
X-Gm-Gg: AZFdTZfHjAVZp4/YTwTazl14PSc5NkFKmj9ttbcv14d2BkgKzV6fM6MYR/ObZyC2F5F
	CvEvpm+g7zkh6Ryb0k8L1Gikblvdw6tQXY+L0hReNj00ugDA3rnvDEYoiEeQdAOb2bvP5YAvWXQ
	O1VPhCRQHQ6Ng6GS191rlEAUnm5uLqnC6zz8XLxuwBvAQUp9Y65XGpO5tV58goRRi8DzLaIWyy5
	ecnVUuyS5Dic9wSP5nHMMAIyhP0a52Ro022BeY7tZuTjceaFwIj7QvsiM2bmMwVQvYJ/unUeWuQ
	aFboznPn3Sx0nXaDFujmUmEPqTBrPEyCURrrDpwGjPYTTUX4jVitNbHdHP8BdCgxJme/qnJuhZH
	fQTPHKbjU20kn510EAQ8bD944j4/MdQIysQZHEmRX3cFer/FaL01DcLZXhoL4YjWH7NcngSDR
X-Received: by 2002:a05:6102:a247:b0:7db:e27:8a72 with SMTP id
 ada2fe7eead31-7db48ae3f85mr126506137.1.1796757111388; Tue, 08 Dec 2026
 11:11:51 -0800 (PST)
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?=C3=98rjan_K=2E_Albriktsen?= <orjan.albriktsen@gmail.com>
Date: Tue, 8 Dec 2026 20:11:40 +0100
X-Gm-Features: Aa3M54qwh__lcnervNkwq405lYVHojmcNaQDOlCsnOpgl1XlozLSnw-4X3qI3-0
Message-ID: <CABz-JeFfmjWqqdRMTc3wXFUYyqWh-A8VqzEAmrhYEc0Rc3ciPg@mail.gmail.com>
Subject: [BUG] X.509: Subject Key Identifier parsing assumes short-form DER length
To: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org
Cc: dhowells@redhat.com, lukas@wunner.de, ignat@linux.win
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

I am investigating a possible X.509 interoperability issue in the
Linux kernel's Subject Key Identifier (SKID) parser.

Observed behaviour

On a Lenovo Yoga Pro 7 14IMH9 (83E2), running Fedora Kinoite 45 with
kernel 7.3.8-300.fc45.x86_64, the following messages appear during
boot:

integrity: Loading X.509 certificate: UEFI:db
integrity: Problem loading X.509 certificate -74
System information:

BIOS: N9CN35WW (2026-06-25)

Secure Boot: enabled

Kernel lockdown: integrity

The active UEFI db contains an X.509 certificate with the following propert=
ies:

Subject: CN=3DCertificate_N9

Issuer: CN=3DLenovoTrustHSM

DER certificate size: 1061 bytes

SHA-256:
e5aad800ace45a7278b2497e0eeb354aeff190c27a579bac365a87d6094c29bc

Its non-critical SKID contains 294 bytes, identical to its DER-encoded
SubjectPublicKeyInfo.

The inner OCTET STRING starts with:

04 82 01 26
followed by the 294-byte value.

Source code investigation

In crypto/asymmetric_keys/x509_cert_parser.c, x509_process_extension()
contains the following SKID length check:

if (v[0] !=3D ASN1_OTS || v[1] !=3D vlen - 2)
    return -EBADMSG;

v +=3D 2;
vlen -=3D 2;
For the actual certificate bytes:

v[1]     =3D 0x82 =3D 130
vlen     =3D 298
vlen - 2 =3D 296
Consequently, this branch would return -EBADMSG (-74).

I verified the exact Fedora source package,
kernel-7.3.8-300.fc45.src.rpm, including its Fedora RPM signature and
payload digests. The source was extracted and the applicable Red Hat
patch applied in a separate working directory.

The patch does not modify x509_cert_parser.c. The same SKID length
check is also present in upstream Linux v7.3.

Additional observations

A userspace model of the relevant branch produced the following results:

SKID lengths 1=E2=80=93127: correct extraction.

SKID length 128: incorrectly shifted extraction of 129 bytes.

SKID lengths 129=E2=80=934096: -EBADMSG.

RFC 5280, section 4.2.1.2, defines SubjectKeyIdentifier as a
KeyIdentifier, which is an OCTET STRING without an explicit size
bound.

Although the Lenovo certificate's full-SPKI identifier is unusual, its
SKID length and DER length encoding do not appear to violate a
mandatory SKID requirement.

Limitations

The above is a source-based evaluation using the actual certificate
bytes, supported by a userspace model.

I have not yet reproduced the result using the complete, unmodified
kernel parser in an isolated test kernel, nor traced the exact
internal return point during boot.

Overall certificate profile and issuer-chain conformance have not been
established. An independent comparison with the official upstream
v7.3.8 source is also pending.

No security impact has been established.

Question

Could you confirm whether the short-form length assumption in the SKID
branch is intentional, or whether the parser should decode and
validate the inner OCTET STRING's DER length before extracting the
identifier?

I can provide the certificate, source-verification documentation and
userspace reproduction material if useful, subject to review before
public disclosure.

The investigation was conducted with assistance from OpenAI ChatGPT and Cod=
ex.

References:

https://www.rfc-editor.org/rfc/rfc5280#section-4.2.1.2

https://www.itu.int/rec/T-REC-X.690-202102-I/en

https://raw.githubusercontent.com/torvalds/linux/v7.3/crypto/asymmetric_key=
s/x509_cert_parser.c

Thank you for your time and consideration.

Kind regards,
=C3=98rjan K. Albriktsen
