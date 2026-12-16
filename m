Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427415;
	b=A96KCbrv5T6TafyRqd2ZHbtR5viAeAanI+UHuKl6AqZGLsM5mASnddnbHXN/fbYOPw0x
	 xVdWC84P6zduU+Kkt09ecOk0rM3cYcp7TdqtbnYqg6IH7BPToFNrr9li3xC2JFknAvWU6
	 eN6n5I0kqcdBCS7/uMYwVEwZ2Kk7XibmS80t7XOMSxs9IUXfSXLl+uh23pjFSkUuINMTT
	 SaIL9DZT7UpFn4xfRvIMu4PhRjO2GnynbsUY18eZyqD542fvYDpVUMLknuNX7n2H6BykC
	 BvaKBGMYKvavEtnfZG6Dg/5vNjmyHK8+LSG2K1GWB5bNmVhl4M3LvDFU7Ro2lP+u4HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427415;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KOe3zBzsq+FTm9ft1tIt2EBU4MdtYsPGvCKAG89Pm48=;
	b=Hvwx1lpo9hiKZLm9OJmge4rSddY8d5gXtqsuPXsrLbhm6Mulj5FxXaheT+vcEp2GaYgK
	 o97fX/pWSjgC7XUYhwXvphWrYE1G/6H+sGRnNODFN05bj9UxiW1KM8sQRUCBrbT7fPFJl
	 dvQ2aYWqJDWQqR59Qy3dXQICOJRlSdU8qn9F15qNE0Xc3vsPgKbtdFHvQT6/naxmoxa1v
	 ptZ0VI5pkYKXxdeNPFRaAbvNIZ2J2iBI3bzJJc87fG3MM72WS/Ca1LYEcjQOiuhO22Dqb
	 iHne0UOGFxrrcZiUkfE1nU1Fyh6l71j66YDb4BpoxUdL+9n5yr0LJnEstlYv0GxpNjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGDbjPYD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E527606A324;
	Wed, 16 Dec 2026 13:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGDbjPYD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 654E41F01562;
	Wed, 16 Dec 2026 13:23:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427414;
	bh=KOe3zBzsq+FTm9ft1tIt2EBU4MdtYsPGvCKAG89Pm48=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hGDbjPYDOkX/kK1wQWCc9XUWKCj25DD2fD9rDYpsiOSFO3vLWOymgVVdvUUL0oKpK
	 hvYHMkGMr0Htexg0+rLS0joKqsCsPfsmOzs1C3IhBJKRjoWMqCnwYEboQmDep4pcLH
	 rOVZ0GLq7releOVDsF25ScnXjN/y8Q/+SCUaWs8pzjlu2fABKLsGS3JD7pd6jy8X8C
	 fyP3a2RdnIdxBSskRHPDNz0yrQ9j6PKV3QUNSun3l8kPNSD+j4lL1kIDCJg+Ysiwc9
	 Gn/Zd0KsxE1ksoxr4NFWyZgaZE+31JcD5TUIugZ+YxmQFwMfbPdCzmkcnr/tgycjlU
	 K7HfR2a2wzCtQ==
Date: Wed, 16 Dec 2026 13:23:23 +0000
From: Lee Jones <lee@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Ihor Odainyi <pv4k@odayny.com>,
	Antoine Sidem <sidemantoine@gmail.com>,
	Aditya Garg <aditya.garg@linux.dev>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sebastian Reichel <sre@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>, linux-pci@vger.kernel.org,
	linux-gpio@vger.kernel.org, linux-hwmon@vger.kernel.org,
	linux-leds@vger.kernel.org, mfd@lists.linux.dev,
	linux-rtc@vger.kernel.org, linux-watchdog@vger.kernel.org,
	keyrings@vger.kernel.org, linux-security-module@vger.kernel.org
Subject: Re: [PATCH 14/14] mfd/macsmc: add ioctl to access smc keys
Message-ID: <20261216132323.GP87716@kernel.org>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
 <20261204131619.5059-15-atharvatiwarilinuxdev@gmail.com>
 <sashiko-outbox-250013@kernel.org>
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
In-Reply-To: <sashiko-outbox-250013@kernel.org>

On Fri, 04 Dec 2026, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 17 potential
> issues to consider:
> - [High] mfd: macsmc: use-after-free in apple_smc_fops_ioctl() after
>   device unbind
> - [Medium] mfd: macsmc: IOCTL_SMC_WRITE ignores FMODE_WRITE on /dev/smc
>   fd
> - [Medium] mfd: macsmc: missing APPLE_SMC_WRITABLE check and late
>   allowlist validation
> - [Medium] mfd: macsmc: raw /dev/smc ioctl UAPI in MFD core with
>   undocumented allowlist
> - [Medium] mfd: macsmc: commit message mischaracterizes 6-key write
>   allowlist
> - [Medium] mfd: macsmc: Missing index bounds check in
>   IOCTL_SMC_GET_KEY_INDEX
> - [Medium] mfd: macsmc: apple_smc_probe() omits OSWD and NATi for
>   macsmc-wdt
> - [Medium] mfd: macsmc: kernel-only BIT() macro used in UAPI header
> - [Medium] mfd: macsmc: UAPI ioctl structs have implicit padding and
>   32-byte key cap
> - [Medium] mfd: macsmc: unconditional /dev/smc registration and
>   unfiltered key reads
> - [Low] mfd: macsmc: return -ENOTTY for unknown cmd in
>   apple_smc_fops_ioctl()
> - [Low] mfd: macsmc: implicit padding holes in new UAPI ioctl structs
> - [Low] mfd: macsmc: commit subject violates MFD prefix and
>   capitalization rules
> - [Low] mfd: macsmc: invalid SPDX license expression in UAPI header
> - [Low] mfd: macsmc: apple_smc_fops_ioctl() returns -EINVAL for unknown
>   commands
> - [Low] mfd: macsmc: ioctl magic 'S' conflicts and lacks
>   ioctl-number.rst entry
> - [Low] mfd: macsmc: commit message misdescribes IOCTL_SMC_WRITE key
>   allowlist
> --

Plenty for you to work through here.

-- 
Lee Jones
