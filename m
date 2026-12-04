Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414567;
	b=tUeIsrHiOdYTqu9/GpWBzsvywe08gNNUkt5x5ruzPbnTyT70h0QF4ufCUOSmCzJlh/hu
	 1n4RYDHzoBYLDZ/mYcdBc+T61KUZ9q/12hloIkDTkBd+WY3ad817jeiSm2TYPrhNrDxk5
	 whu8adsEx+EdlyevxLXehXvKtbcdhzloC6vtUB2C9eWU/L/X4kRyj0vTDiOvaIMmrzR8F
	 p3ndOgcrEBLdXgxo30ZQTtIYV4bdjIHJg/6FjzeT/TAIVN/GniAIW0UyOh1kaAkQ3bLHF
	 NAwXJA9nXMHhSQdIu2X9BXaJnoTWTKTCPoCC0On50rg7ScuhwE5LCKpVXUX3rS/uG8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414567;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=G2lxfIYu+JzfqLCyQcGBVGoZKIVscQuksom8jvEIKh8=;
	b=X4D1gREbyOTPxTWlJsDLvS34BqTqWlgDa3tyvvMG7196S/ea51+dBWiRdstkFRPHyhqn
	 HyNg8d0l0ZT388Wk8lSoTBEUCpy0BxI0yvsJy5v/75DkWNacDZgTQRq4IX4WCcxO9NUXu
	 uTcQOI4ZRJ5AA8MjCbpBbv9KJ2kwYKbNzSjenOoOq19k6gZPYFAI664yi/J0yuoPHsBkS
	 fswSqntUbp0PEf4t+gHmX0CuY8mZgumoZgqUC9+PNaVGnQeR8svUoiTdFv+ZREyR4qJth
	 0ayMeV9M1faF/TNk/fPUhZ1zwjj3tgmYDAk1RD4Iexv0Gq5aW3QnLXgQXFYuceIb7cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kT3cG612;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02FE8606A32F;
	Fri,  4 Dec 2026 20:02:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02FE8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kT3cG612
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796414567; x=1827950567;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=G2lxfIYu+JzfqLCyQcGBVGoZKIVscQuksom8jvEIKh8=;
  b=kT3cG612KjkcQl33RreEtyWeoprvFiDlQEw9h8kAjFQcri0nS/cIDECK
   uBLdh3D0n0Km8rjf/0B7OBCTK3j3XH3E8XgqaPogZowdp7sZhhDRmAydc
   ZFffqAkNlEYTz4r7CbLvNxqF2GYf5xXuwPdu+GBwFEAhw3m/jBKrg+f0k
   3Cy81BwGyznosX4sjYZgXfWc824Ru+ySbQe6oPWlFqNAKMgOks4b84ZSw
   xBtOda5f1qBFb/6Bvk7zBg+UYjEzG/LKPRU2zFHwqlOh+1FT2vq7m3zpT
   hhpV739g7Jjf928bJjgNSy5PUHa+YAgp2BkEaFtwxy47qfGM8O/jItUmm
   A==;
X-CSE-ConnectionGUID: z8AzJk3fShSaK+BWOYmi9g==
X-CSE-MsgGUID: PG8pbbwlShKqsrd4kEclig==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5508069"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5508069"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 12:02:46 -0800
X-CSE-ConnectionGUID: liAWw92+T/SyfqRX6AktVw==
X-CSE-MsgGUID: JecBMolYT4Sdn/59K0ii9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="13941038"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 12:02:35 -0800
Date: Fri, 4 Dec 2026 22:02:32 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Aditya Garg <aditya.garg@linux.dev>
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Ihor Odainyi <pv4k@odayny.com>,
	Antoine Sidem <sidemantoine@gmail.com>,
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
	Nuno =?utf-8?B?U++/vQ==?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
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
	"Serge E. Hallyn" <serge@hallyn.com>, linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-gpio@vger.kernel.org, asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org, linux-leds@vger.kernel.org,
	mfd@lists.linux.dev, platform-driver-x86@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-rtc@vger.kernel.org,
	linux-watchdog@vger.kernel.org, linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org, linux-security-module@vger.kernel.org
Subject: Re: [PATCH 11/14] acpi: disable battery and adapter for x86 apple
 machines
Message-ID: <axMcWBgx--Hh6GZm@ashevche-desk.local>
References: <axL1C-mnA4gNJNi6@ashevche-desk.local>
 <B6359248-87E3-41D7-81B0-668D3A7E859E@linux.dev>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <B6359248-87E3-41D7-81B0-668D3A7E859E@linux.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 05, 2026 at 12:21:14AM +0530, Aditya Garg wrote:
> 
> 
> > On 4 Dec 2026, at 10:45 PM, Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
> > 
> > ﻿On Fri, Dec 04, 2026 at 08:26:48PM +0530, Aditya Garg wrote:
> >>> On 04-Dec-26 07:38 PM, Andy Shevchenko wrote:
> >>> On Fri, Dec 04, 2026 at 08:12:51AM -0500, Atharva Tiwari wrote:
> > 
> > ...
> > 
> >>>> +    if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
> >>>> +            IS_ENABLED(CONFIG_MACSMC_POWER) && x86_apple_machine)
> >>>> +        return -ENODEV;
> >>> 
> >>> This is a hack. And it's even indented wrongly.
> >> 
> >> Do you have a better idea to avoid using duplicate devices?
> > 
> > The commit message is poorly written to advice anything.
> > It's unclear why we have duplicate drivers for the same ACPI HID to begin with.
> > Can MAC case be enumerated differently? When the SMS driver is not compiled
> > this one is still in use, why is it not a problem? So, there are many unaswered
> > questions...
> 
> On Macs you can get battery and adapter stats using both ACPI and SMC. The
> SMC reported values are more reliable so we developed a driver for that. But
> if we use that driver, Linux thinks there are 2 batteries, one from ACPI and
> other from SMC. So we need to disable it from ACPI.
> 
> One way is to simply check is the device is a Mac and disable ACPI
> permanently. Other way is check if SMC is compiled or not. If not, fall back
> to ACPI so that we don't loose battery.

Should we just disable ACPI0002 enumeration via a quirk in somewhere drivers/acpi/ ?
Like acpi_create_platform_device() blocks the devices in the forbidden_id_list.

> I understand the issue with commit messages. The author's native language
> isn't English so he is unable to communicate properly and thus is using AI to
> write the messages. I'll try and help him here.

-- 
With Best Regards,
Andy Shevchenko


