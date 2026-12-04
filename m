Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393334;
	b=TKGjeJ4sRfFJt+nawoYvA7NcgOGPmDWY79uXWWUJmkPmS9tE71mT5Jxo6K8FI6e173ix
	 sxkbG9ZoTVD7imYfER7deQg/xQ3BqrH5u7NmHqWLgPc7BCvmRLxKdUg7UBzVGls2Ka3nh
	 wbDwlV2KM+Cd582qcdJ4of7rcfS1939Z9FJHpq3QRKzYL+UH68McXhulFZ/38a+iZwQ+2
	 9xUOgX6JoyoiNIJRRUEJErE9Jb21wNWPifQBJdXTzVMrZyu0h54R8jTANT7TcZwq2ou5f
	 ORFTpjlT0gCTGvgSv+uN6yz7hYnPpX75n7imgvtVKV443xzLSKbnK+Re9eNYQJWXFHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393334;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=r7cwGppaxeo1rdaYwvFvELbgmmVIG8cWFD6hZ0J/0bw=;
	b=fM0frrQ9236ktnyePOcEzxiyCV+DyZUgNQ3jGQ47aFKMZ8qER20yn0nB8hJ03eLnUlfS
	 ZiAKOaa1D5xOia9xyiwXkcNuHxijYVQtDn4Y3Cp14XqfmG+T2vnTqS4OYOxwoqUt3fy/7
	 QBPp/8lalHwiIMK7XOGxtmuzly+h5b0YF2dI2bh13SKpWM1E/UuNiqwirhs/ge70gmmsD
	 pYPpg3yuDmNGWhaVNwXIwXNMAllPLpx4SddZkiC3Kv/RhCmp9QV/4q+q9QFYhd/axXBHl
	 c+CsIAc/ghZHAdBFjp93pEZkjRnpp8IyNt1ixYxzKJqSc1Hwo1+7E69iyVzJLAwZrMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JnfBJzLh;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC15606A32C;
	Fri,  4 Dec 2026 14:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC15606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JnfBJzLh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796393334; x=1827929334;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=r7cwGppaxeo1rdaYwvFvELbgmmVIG8cWFD6hZ0J/0bw=;
  b=JnfBJzLhhhP7i02OIhSgJH9eUDff6Qu0vGBDHA2XUyvpNMrY7DiyNLGU
   9fL5QZNMB/b8HEmABqwMLPcbrh0rvW9V4FdAdRTj8QPysZZCQobqVbMWA
   hXnALNQO2QENkeZB2tMPpYrtZzVjFNxFQeXHCeom/R31pWjs9tnzhVPLe
   3F13r27u05A9ByGt/oVpuaNEkf9u6D7pyDHwgRdbGVypRdpqJzoJULHI6
   jTL2bF+7hmgjhxLkwxuXC3ELMo4+BQaYilBQ2uWAUQ+ki7gNgVnFCn8D4
   gcpId8SId3txkIhs9cYqWuu0qVVpbleqdoSPXADSzOBJebNBTQdZZbaCP
   Q==;
X-CSE-ConnectionGUID: 4tes68IxSQqA2m5fOJwPxw==
X-CSE-MsgGUID: eKWVT9zpT9mIkAe9h7iIZg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5392820"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5392820"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 06:08:49 -0800
X-CSE-ConnectionGUID: uS9a/vQMQNW2UYw39lFfew==
X-CSE-MsgGUID: HEd/ToNMRXOE19fJ1ejDSQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14289489"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 06:08:37 -0800
Date: Fri, 4 Dec 2026 16:08:34 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
Cc: Ihor Odainyi <pv4k@odayny.com>, Antoine Sidem <sidemantoine@gmail.com>,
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
Message-ID: <axLJYvPr8XmszLZg@ashevche-desk.local>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
 <20261204131619.5059-12-atharvatiwarilinuxdev@gmail.com>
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
In-Reply-To: <20261204131619.5059-12-atharvatiwarilinuxdev@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 08:12:51AM -0500, Atharva Tiwari wrote:
> When macsmc-power is enabled on an Intel Mac, skip acpi-sbs
> and the ACPI battery and adapter drivers, since macsmc-power
> now provides them. This avoids duplicate devices.

...

> +	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
> +			IS_ENABLED(CONFIG_MACSMC_POWER) && x86_apple_machine)
> +		return -ENODEV;


This is a hack. And it's even indented wrongly.

...

> @@ -664,7 +668,6 @@ static int acpi_sbs_probe(struct platform_device *pdev)
>  					acpi_battery_add(sbs, id);
>  		}
>  	}
> -
>  	if (!sbs->manager_present)
>  		acpi_battery_add(sbs, 0);

What the heck is this?

...

Please, read what you is about to send,

-- 
With Best Regards,
Andy Shevchenko


