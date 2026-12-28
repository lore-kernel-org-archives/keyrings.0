Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.225.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798451285;
	b=ITsRe/UL22GAKLSqqKLejFG2zPkL6CuRukpSiaXX4pJ6QYhO7aTYGIz8PA8sBcNNpHme
	 PG9v2Yvu+emveTrhu4+0ZvfEdDvhgPi830jgzmfF9LqaLsjj5++UlMEE1dSdS+779g7y+
	 TslcFHrMekJwJR+rR5IHm5qoLb79Fb98/kt+3sk+tQ8pCEp2Pi/IhnoK3tR4Cj9ikOjlM
	 v0qGYRgsWvr0orwxx05iWMIwAtUWvAU1cWTDU0nF57OkBxnXEYIgE/WNpFgq7i+E0Lckn
	 6wW+ytm9ZZIydM5QqiUjBlF7E3w4zjZK20qE67rj6swwOA79nJ2JKty7LW+KK0aDgoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=HKPfAOU3kJhG2QVW7z/QU3pQFWjo4rUIHXg2NwP4gXc=;
	b=ModyuQlNqQRUESVncyJz4feYP699vyIHR46mffgV8Ji9TCLUHvqFAN8GYEwCMYR3jnvo
	 aY1ywI1SqqCHEn4aTG3R4f/itpp2urtw5Tz9VtdE4dpRRHWf7wdzUk9YbWT1NHprMcF18
	 JHyp4LP2xfysPig7GPikWffutW+ZHVcy7nWeV80pNrpKCAQXD4ZZ906R8MxaYmNTl91Ql
	 no5AYxxZHBVFIKk+FVk1yD+RBg15VpHrQ5jMH5dKejTVgKDvuHlIBoSFcKN+6bmsUomJi
	 xWGqtyX+GNbEuh6urzFZEiL7VokjF/KABdCG/q9Blb1GeaXLczqnM8y3JT0GM7vtZHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MVlLSgBE;
	arc=fail smtp.remote-ip=74.125.225.64
Received: from mail-wr2-f0.google.com (mail-wr2-f0.google.com [74.125.225.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2348F606A31F
	for <keyrings@vger.kernel.org>; Mon, 28 Dec 2026 09:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2348F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MVlLSgBE
Received: by mail-wr2-f0.google.com with SMTP id ffacd0b85a97d-4f13d8d6e62so1924065f8f.1
        for <keyrings@vger.kernel.org>; Mon, 28 Dec 2026 01:48:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798451283; cv=none;
        d=google.com; s=arc-20260327;
        b=Ao7Fv6Ifhu8oLsEbmIJoqKsX4h8R08hGwVZ96w0a8l0Mpk31dQGB3SRSTOfR7x4W/+
         dpWc6eL3jIdq431Ilc+EELPRBlkV+Seagf+5sC+bBjCyoo+exswtbLaGyT4IzEa7Vyxm
         Kio791tnkxLjWOm4Ke0papcnqGWWfN95sPiUaMhwWmehjD/Mpd9HNtVo1PWwAfFUZqph
         pF/YbfZPF+shDrDv+gE4wSL6XiMbXLlPtoRnmN+ShhphfrUHeSEZ/Y79aPL6fGBx0Lth
         ZLAxAeb4kvm+YP6Nk9yqpSP5boHtUEmFiPLbWqhipo1DJ89EJJWH2Q9+4uSnmpnR5s2b
         7vlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:from:dkim-signature;
        bh=HKPfAOU3kJhG2QVW7z/QU3pQFWjo4rUIHXg2NwP4gXc=;
        fh=C3z4b7ql+axo+DWQb935jjN+Qy9wZPlCKhdgdhIrVN0=;
        b=HOiNfx7VJfYgdLJBkCxKOWBhCUCg2Wx1FNyqC7s/I3FkpIz+30opw00kJTa2fWE9XI
         XLAyetipxcN7ZWP3vchw8uMb7s85exve7yI3vFRmpFZico1nqmaVFrQhuryBwrVYEqu2
         v87fUjwNrS3mndl70vnnEUqbnhdMa9/JWyJdd7+yHhkITE185LGJP+BaN03sjteNVeUi
         uk7M66tdhBMvlz/6JtjFG5xTw2Vy3cBv8q9DiTGr9r6bPdExZlIonO/KiWi2OVwq38KW
         PfemiUT2Asbh2Dtt33eKnvMyebTx1AqCFTBW5AHSmO7/PM5aUyUirrO/7dHSoNgrMgc1
         EA2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798451283; x=1799056083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HKPfAOU3kJhG2QVW7z/QU3pQFWjo4rUIHXg2NwP4gXc=;
        b=MVlLSgBE7VTIH+Jn7h14LUZC8SjmmlYa31Jiz7GX7wuF839OkCvoaxQYKpfsHlheAE
         bJsClaiI8bvq4vyfLuvUhNEyLfmXfPX2WiHf0JpP9OyB1JTMRXmXxnYtoKIiM51GmcnR
         AcK0WhTI6PcQahgA+rztmXdzg7P0MpwTvTiODOIbBdKQl6Klia1oiIS1QDlIInvx11Tg
         XfTwdiXo0/6RaCptMtdEykNfiTU/LwcJIo3lDTa4Z9IL7u5J8939Rkv2wJh4c3ggyjf3
         hajTZps+ca+4+rvAT7Yqlwg678ct2xEzerbeSRkfTrxq4J0PIzC5AuVbKayPFWn0W836
         YB1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451283; x=1799056083;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HKPfAOU3kJhG2QVW7z/QU3pQFWjo4rUIHXg2NwP4gXc=;
        b=LaSjuzOinT7tp13QRtK79I0aPYuKRu6surscoFiJiPVeUOgRevYXoaHymmsV0UisSG
         /XzvU13XkHia8uJ43ZIMASsed6dojdUpAo+4fF566hx1VhEUXReSHC8F+uH/NxZ0ZQMf
         bv2iWe9TAiEC4aLCGGwtWPNkfitzND5vfgHbqVqSUoqkt2iE9335Gg4QxoSr/TKrJVfz
         2b/uLphqfE5V/ifwHUPgzx5RWsqM6CyL15HO6NGmocZP1D6s02WePmTp41sIrXesSv0y
         X/yT9XXf+mOU0ZBNewVkkOzwAO/kd79tpH/0dRbiyx/QQv6ly6FJRZifha1Wm+u+R74p
         lIvA==
X-Gm-Message-State: AB4q+uFK+MdcGtB5oPG3BhrxTPEe9PCaeuomyRp6aw6/ucNbLEhQyFlz
	rG6VRbeh4swEuhr6AFIG6uwvIQEWQQYnYPaOsHEEdJo3YDe6F5DvGOkKdouSC1oGmIcKrD6D/dJ
	NNUgMoTjokCiX8SlW+QFbsXmyN4UE4lE=
X-Gm-Gg: AZFdTZcXwSiR7l6kIMpWHlOmSOS4+tu0MY0Np+g1xbqzhHYkWJDif+qvGa2u38udecl
	SwLqgxeYd0aNKm1AMxoOYst1qPgMjqu3tqXQMv8xROG8MuweKvbDLkDhIv4HqWMT7x8eezl6DAm
	4tq8SaeVUAj02HkP923SkIdZONXVYJeoWa4i7MBKqNVTix39R4ZiXMx7WNTDhGyD+hz/M/ZINEu
	IOIPjfQArWJfU7Y3GXYlpSaRgMs9PyjkDdW+mX8ZgkzTLxX4JFyHg5fksMBAUvfknlpHNGRw+gz
	5GWqB7BwIspNmSHe49FOYKeHDM0T5mpw3YI4OzlMleABhrMrceve2e5I5FxUbFl92x1RF5uPn4O
	MFp5EodYFpsz/9s1mCJb7IIEqJaRks8GkXGiqbtEb32S7IQVKeZdrDze5eql5IDXBKuMUb4ZVNc
	HXstBZQqGhgSLsLw==
X-Received: by 2002:a05:6000:420c:b0:4ef:f467:901d with SMTP id
 ffacd0b85a97d-4f00e1d5d63mr29028753f8f.53.1798451283418; Mon, 28 Dec 2026
 01:48:03 -0800 (PST)
Received: from 410555476276 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 04:48:02 -0500
From: sakuyaizayoi979@gmail.com
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 04:48:02 -0500
X-Gm-Features: Aa3M54oKJrJ_CSEjWNFllTqbciKP_QTTHEgjil5Co8vVWjQb_qPPty5R29t4lyo
Message-ID: <CABp393p63YcuY7AVN0_rdDfr-6ZyaJbWV4Kwz=0SCkhT1-MCJA@mail.gmail.com>
Subject: [BUG] X.509: pre-2050 GeneralizedTime breaks import of Certum CA 2
To: dhowells@redhat.com, lukas@wunner.de, ignat@linux.win
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

The asymmetric-key parser rejects the public Certum Trusted Network CA 2
with EBADMSG while parsing its validity dates. It encodes both dates as
GeneralizedTime: 20111006083956Z and 20461006083956Z. The certificate is in
Mozilla NSS's trust store. Its SHA-256 fingerprint is:

  B6:76:F2:ED:DA:E8:77:5C:D3:6C:B0:F6:3C:D1:D4:60:
  39:61:F4:9E:62:65:BA:01:3A:2F:03:07:B6:D0:B8:04

Reproduced without Wi-Fi or privileges on Arch Linux x86_64,
7.3.11-zen1-2-zen, with keyutils 1.6.3 and OpenSSL 4.1.1:

  p=3D/etc/ssl/certs/Certum_Trusted_Network_CA_2.pem
  openssl x509 -in "$p" -outform DER |
    keyctl session - keyctl padd asymmetric certum-compat-check @s

Actual: add_key: Bad message (EBADMSG).
The same command succeeds with Certum_Trusted_Network_CA.pem (no _2),
which uses UTCTime. OpenSSL verifies the self-signature of both with
`openssl verify -check_ss_sig -CAfile "$p" "$p"` using each file in turn.

Linus's v7.4 and linux-next next-20261221 both still have the explicit
1950=E2=80=932049 rejection in x509_decode_time(), checked in source only:
https://github.com/torvalds/linux/blob/v7.4/crypto/asymmetric_keys/x509_cer=
t_parser.c#L697-L715

RFC 5280 section 4.1.2.5 requires issuers to use UTCTime through 2049
(the CA's encoding does not meet that requirement). It also says that
conforming applications must be able to process validity dates encoded
as either UTCTime or GeneralizedTime. Would accepting this encoding on
import, while still enforcing all date and signature checks, be
appropriate for the kernel parser?

Impact: ELL 0.83 tries to import the trust bundle into a kernel keyring
on one of its PEAP certificate verification paths. Failure to import
this unrelated root then aborts the entire trust-bundle verification.
An offline test with the NSS 3.134 anchors reproduced the bundle failure;
removing only CA 2 from the test bundle made the same chain pass. No
network profile or trust store needs to be changed to reproduce add_key.
