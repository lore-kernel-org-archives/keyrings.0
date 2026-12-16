Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797462094;
	b=niMccVcDgR0VGl+y213vYHvav/5NWh2/k/Y2OzPh3ZSkYoxcZlovzjMeX4aAAQlbLNoK
	 j6Ts7pwZnudvFv2LwNytwuWHiDUN412E2yElBnf+vyxe3CLDBoU3tknVMpsTW+5r4Uya/
	 dl/xm9N59Rfq44bcmNerrC9TjJvj6jC6FvTXlXbV/2FoOymtfwVM4G4JmS5dUYNSnaeBV
	 TPMn5F8SWcM7I44BpshKDQ/bkTjEbCSCLlq0da+3f+qQe2wRrjmZKaQVIKAZqzr4VNJxl
	 WIl0yt0fJahYyhKEYApD8JzzSiJEuuKNJL/KlkCYu4Vqfegn4xVdn4o9AvZidxcXTxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=xNo/JCZzPC3jfsnEQDuowk8JNgYvh/0G7Un10B83X/s=;
	b=W6SgPtpz6yIcVlZO4P/yurr/89a0HUwtQTLFqKlsKoO1Gq89lRdvIVVADim0CcP1CMto
	 lY7tHxPHTgVlXbPsyoFMgBayU0oQtG+PMBggB0lIgWGWY1jZEk75TEp9eHc/Tdka8F1vU
	 ff2Yznl5ZuKGR/kPFSf1pP551nwNsfkdk/ECLJDcZT3pblS6SVki3Fro+0vaVXHim8SSo
	 LiKDmpekTUMMrU67XgPw/V4k+6WCf484lPHuIZ43waLJZLgJC/jGy0Pn5LPVwRA9Y48fK
	 K1+Lgvk7XS7kKptNWEo3QlzA+BogC0BNg8agZUgGZ27/SjhPhdoiF8qzJiRJ/Gkr6ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azpvAr7i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF4A606A31D
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 23:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AF4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azpvAr7i
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f04cf66b67so24113e0c.3
        for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 15:01:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797462092; cv=none;
        d=google.com; s=arc-20260327;
        b=HWE7BszDm6ES6ML83rEKToIE5Lo4iEC8hXDO1GW/yJ1+j7hbnIBPE8QP45yHv8U71n
         HU9Cl8h3+6PlCX8m2rN2BzsG9TuEzHeSkhyLfK9Cr2zwKqEsgSSCOzaKYDY6uSmj7HJr
         8N/liJPLEwiPGLbtztufu84iiOFpk9s3cUbktSnNBz+OClOvHgT1ISJBny719az2ap++
         mjBnmhqFndHMWt78YibK+BoJufeq02Xmuk3vgXONKRscAFuvJolRIFww0jDGbSUG15a+
         6Ba6msXblK/H8JcfIvyFX/Dq9tBlwfSUsxMF4IUPu1U3Ze5J7f4vL0ZlIgR1DYM2Gfx+
         OrYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xNo/JCZzPC3jfsnEQDuowk8JNgYvh/0G7Un10B83X/s=;
        fh=CQd7Z8Zvq4lHuVvwOcZcZtSLg7aFBTmk/FmS7rBep/E=;
        b=hQCaRNdc++tt2zrygMqP+ffo/RbfQ1lNOKurtt4lsirbX1/mcBoU17U03pb0qxvs8I
         7ryFkCgxCJqp5OPIopOiBl1e7yGPtBVyoRo/SYAy3vGTJHGoE8OCYrjN+iU4f2cAHjfd
         u2cyq+9RDkQqSCaFmMkKulNyDZOXauCi7ciEEBJA+9S60p8O3nLU7mhfm3HpE9q2Mh3Y
         23qYHPtPgaGbOYYlEh1EE5faVh9NgNvci8H3x1oYSsiTTQkYR69vu0qtMEadWADOK25/
         GuGZ23VnY+pFCnbsu/yFssy/euvxTXzMEKJ6Td/KeHltxD7IfDf8hSxHS74/0cQRgstM
         PTbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797462092; x=1798066892; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xNo/JCZzPC3jfsnEQDuowk8JNgYvh/0G7Un10B83X/s=;
        b=azpvAr7iTngAa0E0+OtXW8dO7Bvoq7m2d//38+gXYyCjQMAgVC1Isj+AfuBa+x1bDe
         JyUJe5tC1t6wdxecsZ+4inechEVPeidxAxmXZKJKEIra70heGaZgBr9bOWnvZZaPGMPz
         jRkJa6I8BJQ4H97+c/0atkk4xUjUqVGc5kkOe+y7MltlsI8iL1Oa/diaSK07NGwP/7X9
         v258j227wzgV0psxwzzxVWJ2WHLX2dS5PKfUXHrI0tdv0KG28o83MLvga3Y5Wx36JKlC
         nwelh8IRnincumhPy34DTuOsL3BPILRd7pg1v5rHGaRZ8wyHHP6SEp1xTxK1m64HaBgj
         dssw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462092; x=1798066892;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xNo/JCZzPC3jfsnEQDuowk8JNgYvh/0G7Un10B83X/s=;
        b=O5qW7lQhLKlePD9wbdzOz50tg4Xu6R8WrK1Pi7ejcQGVkIdOVVBuY2EE3pTG+nLMvj
         aF/tUzP+qWaFNS4m62SM4qpLAZRZEUHBU9D9+2jQH+5uDvwEHmDskPXBxTXO1BAR9MuN
         gFK76gcD58t0YcNwXP/UWhqfkzr47+bZHzkjI69nnSvEFoSXOiuQKW7pIhEYAQ2CrExq
         /2JP/8v+GMzSf+yiztuDNfEJ8O/4l1cVIXZnZCzOaQ8RLXOTw2OOYrTc6UrTN5H9HxIZ
         mCGy5EDS9l0MI+/O2vKharnZN64r/yDIdDu0+Lz9vkxKfv1HBDcTg9glB+IiZFGhUEwu
         LOYw==
X-Gm-Message-State: AB4q+uEdMSn17tOtyRjmkdNg2qiNHn12lZSqNOHpm/ff6q7+Y/zXv07u
	bNEyFibj/R7iPSWif31pzHbu5P8lSilrj0QLKmCzBKJBTvhu/GMlyIQJIuyRBEDHGa1hI16V5nj
	qlo9lgI2Op69dxEG1ok3Ew1tCyF5RFoSvuxQKgyc=
X-Gm-Gg: AZFdTZfhLayLBSJidKVb0w8eKgx9VtrVjk+icloyDWh4c105PIIRugHAHkOwjrkVuxK
	H43+uUZx51y8YlQZtfIoCps75ovNxlFQl0Cb7ujhnWE8tBGVTHC9wljXRi0xnwD5kftBdegfyyJ
	ySzXQGO8cO8eSuQkXIvOH0WEtqTVWR2uthKidhI/bMDZwEKX9eUY05ufF47fowzFWDt0ntHqKjG
	PuHdy7OIYwvEj5ZikHnNzqh4A/0WXlWDdVlurv8ALErJHWb0aMKWuTCtxMxxJANz7YKC4Jryb7N
	zJEqDus8xoHKYA4h0yQzgenePn3XujETUODBjpW51N9Owx/ZdnHXt8ezdphXDuByP7KL/W5zkQv
	+xk+OUV6uTsllaygfxtLsea7DUuSHE0GGg/iimO7wBeMZDb4PeQzXpNhVNh8yJMR8OlRZQf4usT
	hJt4dPyv3QHfW9lNIuCIXjoMg26z5WkZWvT7nya9HNbnpC5zy8Mqt0IU2c37szjBmVXbAgJ5kVz
	j0oIIlLuCpaQ/+EbG9/fAQ=
X-Received: by 2002:a05:6122:d25:b0:5f0:3c86:b775 with SMTP id
 71dfb90a1353d-5f1adcebf64mr1776487e0c.19.1797462091886; Wed, 16 Dec 2026
 15:01:31 -0800 (PST)
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CABz-JeFfmjWqqdRMTc3wXFUYyqWh-A8VqzEAmrhYEc0Rc3ciPg@mail.gmail.com>
 <ayEVwgQM3XPN3Sjg@wunner.de> <CABz-JeGvsrr6Xc8jopGY7Y9SZMxOLCyEGV8_4em0fY=_BHt6DA@mail.gmail.com>
 <ayJeVmuwQG-tTAuy@wunner.de>
In-Reply-To: <ayJeVmuwQG-tTAuy@wunner.de>
From: =?UTF-8?Q?=C3=98rjan_K=2E_Albriktsen?= <orjan.albriktsen@gmail.com>
Date: Thu, 17 Dec 2026 00:01:20 +0100
X-Gm-Features: Aa3M54oCmeK1VbLy8XrfU5G7ehPKfsiqtkvEfTLUjdteZHFO73mMwBWkNry40yE
Message-ID: <CABz-JeHj5eQYEpBxy7C=dc1MePBZyTbCz+DVSE_L0nGHTPQyvQ@mail.gmail.com>
Subject: Re: [BUG] X.509: Subject Key Identifier parsing assumes short-form
 DER length
To: Lukas Wunner <lukas@wunner.de>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	dhowells@redhat.com, ignat@linux.win
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lukas,

I am happy to confirm that the corrected patch resolves the issue in
the QEMU/KVM test environment, using the keyctl method you suggested.

Both kernels were built from the same verified Fedora 7.3.8 source
package, using the same base kernel configuration.

Unpatched kernel:

7.3.8-feil006-baseline
add_key: Bad message
Exit status: 1

Patched kernel, including your confirmed pointer arithmetic correction:

7.3.8-feil006-patched
464829890
Exit status: 0

The same original Lenovo Certificate_N9 DER file was used in both
tests, with SHA-256:

e5aad800ace45a7278b2497e0eeb354aeff190c27a579bac365a87d6094c29bc

Both kernels booted successfully. No changes were made to the
production kernel, Secure Boot, kernel lockdown or UEFI configuration.

The corrected patch has therefore been successfully tested against the
original certificate. Physical UEFI boot testing remains outstanding.

Tested-by: =C3=98rjan K. Albriktsen orjan.albriktsen@gmail.com

Thank you very much for your help and for preparing the fix!

Kind regards,
=C3=98rjan

ons. 16. des. 2026 kl. 10:48 skrev Lukas Wunner <lukas@wunner.de>:
>
> On Wed, Dec 16, 2026 at 10:31:37AM +0100, =C3=98rjan K. Albriktsen wrote:
> > Before testing, I noticed the following line in asn1_decode_length():
> >
> >     memcpy(&longform + sizeof(longform) - *llen, data + 2, *llen);
> >
> > Since longform is a u32, would the pointer arithmetic here operate in
> > units of sizeof(u32) rather than bytes?
>
> You're absolutely right, this should rather be:
>
>         memcpy((u8 *)&longform + sizeof(longform) - *llen, data + 2, *lle=
n);
>
> Thanks,
>
> Lukas
