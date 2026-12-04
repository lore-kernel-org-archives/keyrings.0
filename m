Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415234;
	b=CweAFMSOZMgIUYQEwZWCDgOpCDueZLcoj3GsWT3xWWv4hiV63OGZqhi+0FmmI80t2mqz
	 YzWiTvbVd+9zbJiYbdthvfHMe0D2rjA0DDw3DXzMAk7OXecAro4O+ViNqZ+C2avyYQhTg
	 KtTWHbf5DD8jBVPw2bINQTZrnB/i4MOpcA6gDBouPCXMm9+QbW29xSoq6OSLHGwKbjjeX
	 euLvQu0IKRq7/4ZWushtkuKEqCzy35WHvnAtIrLfgQRSiJf484VqwH2C7wZ87qWfO0+MN
	 Hbqn6fA+XsVH0aCbi8/lf9YJBD3exRtTUf4+Ove9fi5UfZmsbJcTm8Dg4ErMkUe5fFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415234;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Iait4SRtE7FgT1dHpzA2zGLOylqDs8IX7ShTYjlGpMs=;
	b=TBcEe6iHOo1Wnnz3eOhDU16rEKXgvfHwm01xy8coTxOhFicV+BFbqgorQBFKKjjS4VmY
	 RpL3uXlTTNIsPT1OkksmkQUVLiIFfILRe+j7jHZiWi04F98n6/vrQl7/++l9/0vxkowpP
	 FVm4qq46eT/v6ILaWAX8wAIRbduirsOVLBaH/c15ZhR7mK0Ws5CFcytXsd/mmEbr590U9
	 T6tmttitIM5zWEZMr4OAiQyg2JTijuii/NGlmGa/VZHBZRzyw0T8uJTx35Z5vfG4pDTwb
	 +k6qvGahKPzBEKJC5I2TT6bTA2OA84WqSYBvTz0HGJOvZ+cKFrwS2UvNkix/2VfIdAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7iG4y32;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 73241606A322;
	Fri,  4 Dec 2026 20:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7iG4y32
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 57F8C1F00936;
	Fri,  4 Dec 2026 20:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796415234;
	bh=Iait4SRtE7FgT1dHpzA2zGLOylqDs8IX7ShTYjlGpMs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l7iG4y32AxSPUn053XKOy848f8TcOvzpCARh8KbTQsbP5zE1U+6eH/1iVR1X88cQ6
	 3jvmmOcyFfI5z9ufxDJnOiulN28K/WMNqCcITDbXn4qKDnCato5+7yI2CO6ZWZKomE
	 BQE7zrOOskNMlaSce1UWiHxmheQGClDG5WnKOoyNEh+qLqvztmMw2MIrez7jwIDMax
	 ASAFSWR2zU4UwgZdPN/ozmAlXn5RS5GnwfWmKGsboHklbfpz1Iv1FtzUNBXKGHJa5f
	 hTO82P4yQ07l3angwRqlY1DzRiLgOd3OoVQUilYK6kWgBCIIKPaxw5BGveMSgtzedF
	 WW4orDdyIdcQw==
Date: Fri, 4 Dec 2026 22:13:50 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: sashiko-reviews@lists.linux.dev,
	Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Ihor Odainyi <pv4k@odayny.com>,
	Antoine Sidem <sidemantoine@gmail.com>,
	Aditya Garg <aditya.garg@linux.dev>, Andre Eikmeyer <dev@deq.rocks>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sebastian Reichel <sre@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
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
Subject: Re: [PATCH 13/14] hwmon: add support for x86 macs in macsmc-hwmon
Message-ID: <axMe_qHDsBnC7LbN@kernel.org>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
 <20261204131619.5059-14-atharvatiwarilinuxdev@gmail.com>
 <sashiko-outbox-250014@kernel.org>
 <ca889e3f-107c-4c19-9705-1ca786236c27@roeck-us.net>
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
In-Reply-To: <ca889e3f-107c-4c19-9705-1ca786236c27@roeck-us.net>

On Fri, Dec 04, 2026 at 10:45:03AM -0800, Guenter Roeck wrote:
> On 12/4/26 06:48, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 11 potential
> > issues to consider:
> > - [High] hwmon: macsmc: NULL pointer dereference in DT sensor label
> >    handling
> > - [High] hwmon: macsmc: redundant SMC probes cause multi-minute PIO
> >    probe stalls
> > - [Medium] hwmon: macsmc: uninitialized count read in
> >    macsmc_hwmon_populate_sensors_acpi()
> > - [Medium] hwmon: macsmc: heap OOB write in
> >    macsmc_hwmon_register_sensors_acpi()
> > - [Medium] hwmon: macsmc: invalid sensor keys and missing key validation
> >    on ACPI
> > - [Medium] hwmon: macsmc: unvalidated F%dID read and fatal optional fan
> >    key errors
> > - [Medium] hwmon: macsmc: missing big-endian conversion for integer keys
> >    on ACPI
> > - [Medium] hwmon: macsmc_hwmon_resume() skips FS! and target restore,
> >    uses legacy PM
> > - [Low] hwmon: macsmc: outdated docs, MODULE_DESCRIPTION, and whitespace
> >    changes
> > - [Low] hwmon: macsmc: u16/__be16 mismatch in
> >    macsmc_hwmon_write_old_fan_manual()
> > - [Low] hwmon: macsmc-hwmon uses deprecated legacy
> >    platform_driver.resume callback
> > --
> 
> Too much for me to even look at. Please fix.

It's the longest dump from Sashiko I've seen so far so totally
understandable...

Br, Jarkko
