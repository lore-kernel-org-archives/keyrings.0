Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866202;
	b=QSrco7DgEG7s8PUa4lmWeqz0ZnOFXbK0TD1fNRtk18fMxEXbuOH7HfAgYe7b3IbN8b3v
	 /KjjKVEOjpR41sMb2O7y3E3/OezN1MG7TzABgv6ZDFB0DEaCx8j/2Bae5tLWJY60FwxzI
	 p5R49AOM90hcrgi/ycnTzU9U3Cf9Qilba5FFdTDD97f++r+5KT5aVET+Tt51BceOlBOVk
	 k4FUgLNCYN0NVIghVoztHOhdkecVn/6hdW+ShPKMi++V1EbToEPx10CJszyD0QAb15dRF
	 RI2V1Rk0uW8SB/0dglQLIlX82YGENSDeHBi6RSHlH7mR1V1lA9VKPoZyFEpGzjjDTKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866202;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cN5ojWL42cQwnHCs4Kon7sMRHr39mjEtCClLSMrd6t4=;
	b=gdEqDHNrU3hiLrYXfoRWVbPVO4jt6EcjYlTu4CZ1RKkgN2oC6/BcWjX1NrqZihvw3TYh
	 Fh7s7TyPGZ2dAtft2OVclWvcYBMYstzzIZYbAdRkxMRwNlmUfxMdVpd/kf6nv6/NZezcp
	 qaAZe8EUTni5bYrIQS8KZjsAqjqIn2gjT/UAqvgRWUAt//jYVfTReq8ye+A3KgBKMY32F
	 7HspbpLWl7qT4dQcvt7d1/Jv81h/A/W6pSDByCAJuvlL2eqf2P2fJgFm5VtcEEhTchUIv
	 2P5IqT/haqiSAl3S6aEAWoJK8mU4XrIQAsEhRrXGfBhNz6iTEFxPT/j9PutD91q6dCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lOs/XuEx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36E0606A31A;
	Thu, 10 Dec 2026 01:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOs/XuEx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6BB21F0092B;
	Thu, 10 Dec 2026 01:29:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796866201;
	bh=cN5ojWL42cQwnHCs4Kon7sMRHr39mjEtCClLSMrd6t4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lOs/XuExVEO3vV/aJsAIYLU9IUQZFRJXasM9PqaAApFmzlvzWEwBcYoUbfZxggNQE
	 O+iLI2DIwhiCpjMVDhATVjOYOWK8YndNhYbz3s5EkX8r7BSQba3R1XdRsNZ6WqfIwH
	 9qkuGPlEbCzl8JiF59UfZArM95GtVuN9fYSNAfpbbj0qSVz2LIDmXsOfY8dZUCiTNV
	 SHxaXO2aVOjmJUehUC6MgXDGoKys/TYrxwGTj4nghY2PEUDOridUXT4Zyg/E08LLSF
	 +hDbYRCRliPJ0p9HWljIrWd8F/Y4mnl39KgofArRP3DvZi4if5Om8WP0QOq8tSXUYe
	 V9YtHkjd53CkQ==
Date: Thu, 10 Dec 2026 01:29:43 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
Cc: alexandre.belloni@bootlin.com, andy@kernel.org, asahi@lists.linux.dev,
 bhelgaas@google.com, bp@alien8.de, brgl@kernel.org,
 dave.hansen@linux.intel.com, dlechner@baylibre.com,
 dmitry.kasatkin@gmail.com, eric.snowberg@oracle.com, griffin@kroah.com,
 hansg@kernel.org, hpa@zytor.com, ilpo.jarvinen@linux.intel.com,
 j@jannau.net, jarkko@kernel.org, jmorris@namei.org,
 keyrings@vger.kernel.org, lee@kernel.org, lenb@kernel.org,
 linusw@kernel.org, linux-acpi@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org,
 linux-hwmon@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-rtc@vger.kernel.org,
 linux-security-module@vger.kernel.org, linux-watchdog@vger.kernel.org,
 linux@roeck-us.net, mfd@lists.linux.dev, mingo@redhat.com, neal@gompa.dev,
 nuno.sa@analog.com, paul@paul-moore.com, pavel@kernel.org,
 platform-driver-x86@vger.kernel.org, pv4k@odayny.com, rafael@kernel.org,
 roberto.sassu@huawei.com, serge@hallyn.com, sidemantoine@gmail.com,
 sre@kernel.org, sven@kernel.org, tglx@kernel.org, wim@linux-watchdog.org,
 x86@kernel.org, zohar@linux.ibm.com
Subject: Re: [PATCH 04/14] iio/light: add new driver for macsmc
Message-ID: <20261210012943.5fd4abd4@jic23-hlaptop>
In-Reply-To: <20261208085507.5348-1-atharvatiwarilinuxdev@gmail.com>
References: <20261206225510.5bda292a@jic23-hlaptop>
	<20261208085507.5348-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue,  8 Dec 2026 03:55:06 -0500
Atharva Tiwari <atharvatiwarilinuxdev@gmail.com> wrote:

> > This turns up quite a bit with devm_ actions added to unregister it again.
> > Can we perhaps consider a standard devm_blocking_notifier_chain_register().
> > I would be a little more complex as it would need to allocate storage for
> > the two pointers needed to unregister but not too hard and there
> > are a lot of devres examples that do this to copy.
> > 
> > If that's for some reason not acceptable outside this driver you could
> > still have a local version.  
> 
> I agree that this should be a devm_ action but IMO it should be a separate patch
> outside of this patchset, as it does not really make sense for a generic change to
> be in a driver addition.

A change like this can be done in two ways.

1) Changes to existing upstream code as first user.
2) Changes to make a forthcoming patch simpler.

In this case we are on number 2.  It will simplify your code hence
it is appropriate (though not necessary I think) to have it as
part of this series.  I'd say 2 is the more common of the the cases.

Jonathan

> 

