Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404022;
	b=0AElPImuPzKMfa98KQS9e/06mr4iZ+/NjxXssAyL9yK1SH63dKvX8mHsgnv59zKcLJAe
	 5ui21J31ncBlLEOqKojQOxmnwJiVws4NmboN5i2wtNbMSs88VsX2MlHngwm+sb5ZlH6Kb
	 yesburRwpDRZe3xnRLIV3DzcckjHzwLSBEsvWcyWQgqKn0FU0FQ8Av6+vk96JLW2c0nxq
	 LWYBgJ/mS6KAcbBsDo20XdLZ1qdEy79XkFaiMJm7WtKCOoLtVkAXL9PI0yT9yXFIjipkg
	 cjcFJ4uwZs3Ieq5pD3BzhDsTvvXAFYdAYoceIJotq1/adWZg5s7+N8JAf9d+2GmPo5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404022;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Zob7oJZD80WsEmfFcAtdqT3BwaoKgNn2oysUsDEKlxo=;
	b=pDBrT9NOZArarGwmaYrYidtNKVRgPxfXBWY3U81LHZFSY6nE4jONW93H44pybiu52vBT
	 Texf+v8SqqQOB8LYgEoowdKZwKFnw+Qm7FtyaRsF3UhLpT6uxIL3uoYM0+u1QXZTdsTe1
	 xaO7PZE7PgFBpjq86VfjYAufXF3fvA+VponC0E7KoGCN2IhRGetBe/SUIyKskoES409GT
	 a+ZmYi4spjlBe+FLD6pv/i8KtsNvqKEmtmoekbwrP9rWkVRaKCiSoH7Wef2/FJKl7c0EG
	 aLWdaWqnlgWuDT/vHfUxAPhk/n9CSYF2Ybq6WGJFSGY8HoRWVXqbYv0jf67e/N7MD/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LZ4Ad2zm;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2D1606A322;
	Fri,  4 Dec 2026 17:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C2D1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LZ4Ad2zm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796404022; x=1827940022;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Zob7oJZD80WsEmfFcAtdqT3BwaoKgNn2oysUsDEKlxo=;
  b=LZ4Ad2zmlNH6szCMrMMTYLshatU5h3CyIkJyRle8EhF+RK85QZFjelzZ
   s9iD+pojBhlDTmuw7fOu1nyKIrklBxw1zuicYwWyYmlh42l6G1lncLaw2
   WCXRbJfYJ9t950MOXQyGM8PIuhyr1D3CaT+e5REB8EGp6VtOgWIPOuGbz
   cjNn9TMvhqR/JenMijpW78cZLmHFKNGw5p1hqlhvvthtG7BZlNZOcjEv9
   MA7kBehkPPfOcsHmXX7Em0txtw2i/SwOp2L86KR23EY5FCR+M8l9t6mOv
   8Rcrjjn661bD32LCBEEI+lkxZ5NgBdCTvwG300hH8QqQ7lDps/YineG4K
   Q==;
X-CSE-ConnectionGUID: roxdZum8QUCZdZmdwCt9wg==
X-CSE-MsgGUID: LP03psKTRZuk1xhMgkjGcw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5294148"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5294148"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:07:01 -0800
X-CSE-ConnectionGUID: pzgRZIY3ShWS6RKuJX/zBw==
X-CSE-MsgGUID: 8iVqHb2iS4K71DIURQhRhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14415607"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:06:50 -0800
Date: Fri, 4 Dec 2026 19:06:47 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Aditya Garg <aditya.garg@linux.dev>
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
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
Subject: Re: [PATCH 07/14] rtc: add support for x86 macs in macsmc-rtc
Message-ID: <axLzJ855jcuues_Q@ashevche-desk.local>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
 <20261204131619.5059-8-atharvatiwarilinuxdev@gmail.com>
 <axLKYu1AxH7NJF1Z@ashevche-desk.local>
 <cfc2d2b7-0f7a-46ba-bee8-5cdd23ca06e1@linux.dev>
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
In-Reply-To: <cfc2d2b7-0f7a-46ba-bee8-5cdd23ca06e1@linux.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 08:18:54PM +0530, Aditya Garg wrote:
> On 04-Dec-26 07:42 PM, Andy Shevchenko wrote:
> > On Fri, Dec 04, 2026 at 08:12:47AM -0500, Atharva Tiwari wrote:

...

> > Overall impression that you copied'n'pasted AI slop without much effort made on
> > editing and understanding. Also looks like each patch requires a logical split
> > to a mini-series.
> 
> The whole code is being developed before AI was compatible enough to generate
> all this. Thanks for the AI insight. The logical split is good enough IMO.

Not only me thinks otherwise.

> Pretty much same as what Asahi Linux did.

Is Asahi Linux now the Golden Standard for the Linux kernel patches?

> I would be nicer if you could elaborate the split by a few examples rather
> than just making a statement.

Examples? Hmm... I'm puzzled a bit by the request, but if you really want
something, take any of my 8+ patch series in the past from Git history.

-- 
With Best Regards,
Andy Shevchenko


