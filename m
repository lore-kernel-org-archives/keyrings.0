Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811449;
	b=kz1CTVB9nUqtGKWCQ79lAB18Zd79HG0CMF7ff7UJOyavq+F08pjRb94nDDsD10CGIkJc
	 hZ41o48dVr70g7kYB7QwwvHpwFTZ2CpyGNPRBx/TbAPV8H4Ax/4IFrMcdALGGfOWydO9P
	 VX+qu5qyxPPLk267kQ11QQz6xkL6vS59A8NA+P69UqgNq+6oCin6Vkd72Te2D6FSHNXCn
	 SFEngQ5d5zDTAAjEhl7e9X0dUA7f+1jHpGdYjBVMa6N/87uDLC+QXpPfJ5sHUhaxB55rr
	 4hOUUOB1RK14odqyk8R03KI9deUG+Sw3/uk5LBCgMPk0bKft6ItU5/BDOLqOOPbsBzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811449;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:
	 X-Spam-Level:X-Spam-Flag;
	bh=Kh4WpH/x/EFOdqYu43QL/logSrTAMK5qtEs0oo2gvZA=;
	b=3h0IrU328d/dITT9xx7zxxymbaOrYMDnng8NTopXaD662HYsjiUPPwEHUwPnEQUd3k+L
	 p4iPiqpqo8jAJuzrrky340F7dSLfADPQCajb6NL3cB7GX55YxlEDJsK2U5kSuCCNJT1rw
	 I1GIbtzBdaAM7jn23rXkpIENkDb5eLM3ra3it6RGkemLLDdJrE/k4QG1Tq34MO13ATd2T
	 EpCss8ZxFXg38kaMIBV8i3lrz0ywZu8yrFGjxuZoc2qc/jmPNiPFPYd78Dul1bXZyEAVW
	 zJHbsuyT+uijoqZ+fxUKt1enr8+4C0D/4/hffj4or/46Tj5tPm/hyD+9dZETl4LmaZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ArtUbk+y;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YI488vgE;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=j1HjlXf5;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="LxuLev/p";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF170606A31D
	for <keyrings@vger.kernel.org>; Wed,  9 Dec 2026 10:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF170606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ArtUbk+y;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YI488vgE;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=j1HjlXf5;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LxuLev/p
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id E8F092284D;
	Wed,  9 Dec 2026 10:17:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796811447; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Kh4WpH/x/EFOdqYu43QL/logSrTAMK5qtEs0oo2gvZA=;
	b=ArtUbk+yhxcnDAYMJ723vAsVSaWbsbaqpd8JY2db8YmuuxZ/+/aXF0+DtIrFazywK66nJN
	axeHMYHnkAS/UXTspb7svxKSwOiEUM/Lr874Ra6ewqYOEGiCJ/rAhQQUHMW4S7dCD8JhzU
	6dT63AHR5Xv9ToUQkr7t75thZ2er4no=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796811447;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Kh4WpH/x/EFOdqYu43QL/logSrTAMK5qtEs0oo2gvZA=;
	b=YI488vgEm+agh2NK/5VAAjJ0QseCpplwKcko3Qgo3uvKRlbeY7CPecQ0BPC8gnzy2X4uWi
	tnk8GYtYs7ciKCDA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796811446; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Kh4WpH/x/EFOdqYu43QL/logSrTAMK5qtEs0oo2gvZA=;
	b=j1HjlXf5JH8tkNaOeFMl7btbz/OWOrzQpQklaNkgAswSAmfBhyMM2pZjlQU/8Dl8baOZcb
	mc6dcAQt03aUy94UIDeDE6jhN4ii9Pn8eOoPJi7/ihN0R344VmYNLha98b0Z46s1/CsEuj
	M0XM+zSevQLTYBz2dme0ZI0/9dR/jo4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796811446;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Kh4WpH/x/EFOdqYu43QL/logSrTAMK5qtEs0oo2gvZA=;
	b=LxuLev/pThT7krRuodqmZwOJS7V6bKPIOJuKjcB5R16aZw6Ie0tVLPHVPfni3poNhdRxyi
	Bn8pRH3r790KEUDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 79565134AB;
	Wed,  9 Dec 2026 10:17:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id YCz+ErYqGWtMEAAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 09 Dec 2026 10:17:26 +0000
Message-ID: <c71785c5-b31b-4c29-9d95-dca7771f543f@suse.de>
Date: Wed, 9 Dec 2026 11:17:25 +0100
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 05/15] nvme-common: Separate out keytype 'psk'
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-5-78b559207d47@kernel.org>
 <sashiko-outbox-256488@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-256488@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.999];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWELVE(0.00)[17];
	ARC_NA(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email,infradead.org:email]
X-Spam-Score: -13.29
X-Spam-Level: 
X-Spam-Flag: NO

On 12/8/26 1:42 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] nvme-common: Kconfig inversion breaks vmlinux link with modular
>    keytype_psk
> - [High] nvme: missing NVME_KEYTYPE_PSK select in NVME_FABRICS breaks
>    vmlinux link
> - [High] nvmet: removing NVME_KEYRING select from NVME_TARGET breaks
>    vmlinux link
> - [Low] nvme-common: MAINTAINERS typo keytype-psk.c and orphaned common
>    files
> - [Low] nvme-common: unnecessary CRC32 select and unused headers in
>    keytype_psk.c
> --
> 
> commit b8749bfec74772457bea0b029b516b4cf7a0ba04
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-common: Separate out keytype 'psk'
> 
> This commit moves the 'psk' keytype definition, lookup, and validation
> helpers from drivers/nvme/common/keyring.c into a separate
> drivers/nvme/common/keytype_psk.c module controlled by
> CONFIG_NVME_KEYTYPE_PSK.
> 
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 93abbb315065d..c69ba4d35d7f3 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -20041,7 +20041,6 @@ F:	Documentation/ABI/stable/sysfs-nvme
>>   F:	Documentation/admin-guide/nvme-multipath.rst
>>   F:	Documentation/fault-injection/nvme-fault-injection.rst
>>   F:	Documentation/nvme/
>> -F:	drivers/nvme/common/
>>   F:	drivers/nvme/host/
>>   F:	include/linux/nvme-*.h
>>   F:	include/linux/nvme.h
>> @@ -20051,10 +20050,14 @@ NVM EXPRESS FABRICS AUTHENTICATION
>>   M:	Hannes Reinecke <hare@suse.de>
>>   L:	linux-nvme@lists.infradead.org
>>   S:	Supported
>> +F:	drivers/nvme/common/auth.c
>> +F:	drivers/nvme/common/keyring.c
>> +F:	drivers/nvme/common/keytype-psk.c
>>   F:	drivers/nvme/host/auth.c
>>   F:	drivers/nvme/target/auth.c
>>   F:	drivers/nvme/target/fabrics-cmd-auth.c
>>   F:	include/linux/nvme-auth.h
>> +F:	include/linux/nvme-keyring.h
> 
> [Severity: Low]
> There is a typo in drivers/nvme/common/keytype-psk.c (the file created is
> drivers/nvme/common/keytype_psk.c with an underscore), which breaks
> scripts/get_maintainer.pl --self-test.
> 
> Removing F: drivers/nvme/common/ without matching the remaining files also
> orphans Kconfig, Makefile, .kunitconfig, and tests/auth_kunit.c under
> drivers/nvme/common/.
> 
Will be fixed up in the next round.

>> diff --git a/drivers/nvme/common/Kconfig b/drivers/nvme/common/Kconfig
>> index f1639db65fd38..6c93ecd984ba4 100644
>> --- a/drivers/nvme/common/Kconfig
>> +++ b/drivers/nvme/common/Kconfig
>> @@ -4,6 +4,12 @@ config NVME_KEYRING
>>          tristate
>>          select KEYS
>>   
>> +config NVME_KEYTYPE_PSK
>> +       tristate
>> +       select KEYS
>> +       select CRC32
>> +       select NVME_KEYRING
>> +
> 
> [Severity: High]
> Does this select direction allow CONFIG_NVME_KEYRING=y with
> CONFIG_NVME_KEYTYPE_PSK=m, breaking the vmlinux link?
> 
> nvme_tls_psk_default() in drivers/nvme/common/keyring.c calls
> nvme_tls_psk_lookup() under IS_ENABLED(CONFIG_NVME_KEYTYPE_PSK), while
> keytype_psk.c calls no symbols from keyring.c.
> 
> With CONFIG_BLK_DEV_NVME=y, CONFIG_NVME_HOST_AUTH=y (forcing
> CONFIG_NVME_KEYRING=y), CONFIG_NVME_TCP=m, and CONFIG_NVME_TCP_TLS=y,
> CONFIG_NVME_KEYTYPE_PSK evaluates to m.  Built-in keyring.o then fails
> to link vmlinux with an undefined reference to nvme_tls_psk_lookup().
> 
> [ ... ]
> 
Kconfig selection will be fixed in the next round.

>> diff --git a/drivers/nvme/common/keytype_psk.c b/drivers/nvme/common/keytype_psk.c
>> new file mode 100644
>> index 0000000000000..71c48409e8027
>> --- /dev/null
>> +++ b/drivers/nvme/common/keytype_psk.c
>> @@ -0,0 +1,124 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/*
>> + * Copyright (c) 2023 Hannes Reinecke, SUSE Labs
>> + */
>> +
>> +#include <linux/module.h>
>> +#include <linux/crc32.h>
>> +#include <linux/base64.h>
>> +#include <linux/unaligned.h>
>> +#include <linux/seq_file.h>
>> +#include <linux/key-type.h>
>> +#include <keys/user-type.h>
>> +#include <linux/nvme.h>
>> +#include <linux/nvme-tcp.h>
>> +#include <linux/nvme-keyring.h>
> 
> [Severity: Low]
> keytype_psk.c does not use linux/crc32.h, linux/base64.h,
> linux/unaligned.h, linux/seq_file.h, or linux/nvme-tcp.h.  Similarly,
> config NVME_KEYTYPE_PSK in drivers/nvme/common/Kconfig selects CRC32
> unnecessarily, pulling it into NVMe target-only TLS builds.
> 
Will be fixed with the next round.

> [ ... ]
> 
>> diff --git a/drivers/nvme/host/Kconfig b/drivers/nvme/host/Kconfig
>> index 31974c7dd20c9..b9efd66cec99c 100644
>> --- a/drivers/nvme/host/Kconfig
>> +++ b/drivers/nvme/host/Kconfig
>> @@ -103,6 +103,7 @@ config NVME_TCP_TLS
>>   	select NET_HANDSHAKE
>>   	select KEYS
>>   	select TLS
>> +	select NVME_KEYTYPE_PSK
>>   	help
>>   	  Enables TLS encryption for NVMe TCP using the netlink handshake API.
> 
> [Severity: High]
> Can built-in fabrics.o fail to link against nvme_tls_psk_validate_key()
> when CONFIG_NVME_FABRICS=y and CONFIG_NVME_TCP=m?
> 
> Because NVME_TCP_TLS is a bool depending on tristate NVME_TCP, selecting
> NVME_KEYTYPE_PSK here evaluates to m when CONFIG_NVME_TCP=m and
> CONFIG_NVME_TCP_TLS=y.
> 
> config NVME_FABRICS still selects NVME_KEYRING if NVME_TCP_TLS, not
> NVME_KEYTYPE_PSK.  When CONFIG_NVME_FABRICS=y (for example via
> CONFIG_NVME_RDMA=y), nvmf_parse_key() in built-in fabrics.o references
> modular nvme_tls_psk_validate_key() and breaks the vmlinux link.
> 
Kconfig selection will be fixed with the next round.

>> diff --git a/drivers/nvme/target/Kconfig b/drivers/nvme/target/Kconfig
>> index 69bde270115e2..0346c1b0b4254 100644
>> --- a/drivers/nvme/target/Kconfig
>> +++ b/drivers/nvme/target/Kconfig
>> @@ -4,7 +4,6 @@ config NVME_TARGET
>>   	tristate "NVMe Target support"
>>   	depends on BLOCK
>>   	select CONFIGFS_FS
>> -	select NVME_KEYRING if NVME_TARGET_TCP_TLS
>>   	select KEYS if NVME_TARGET_TCP_TLS
>>   	select SGL_ALLOC
>>   	help
>> @@ -99,6 +98,7 @@ config NVME_TARGET_TCP_TLS
>>   	depends on NVME_TARGET_TCP
>>   	select NET_HANDSHAKE
>>   	select TLS
>> +	select NVME_KEYTYPE_PSK
>>   	help
>>   	  Enables TLS encryption for the NVMe TCP target using the netlink handshake API.
> 
> [Severity: High]
> Does removing select NVME_KEYRING from NVME_TARGET break the vmlinux link
> when CONFIG_NVME_TARGET=y, CONFIG_NVME_TARGET_TCP=m, and
> CONFIG_NVME_TARGET_TCP_TLS=y?
> 
> Because NVME_TARGET_TCP_TLS depends on tristate NVME_TARGET_TCP,
> selecting NVME_KEYTYPE_PSK here leaves both CONFIG_NVME_KEYTYPE_PSK and
> CONFIG_NVME_KEYRING as m.
> 
> Built-in nvmet then fails to link vmlinux with undefined references to
> nvme_keyring_id() in nvmet_ports_make() (and nvme_tls_psk_refresh() in
> nvmet_auth_insert_psk() when CONFIG_NVME_TARGET_AUTH=y).
> 
Kconfig selection will be fixed with the next round.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
