# FB_TOKAMAK
FreeBasic de simulación de físicas 3D con el motor Tokamak

Tokamak 3D Physics  
basado en el "wrapper 0.71" del foro de blitz basic:  
https://www.blitzbasic.org/forum/topic.php?id=410  

Pero "NO" usando las librerias que alli se indican, las "tokamak_lib_1_2_5" por que NO FUNCIONAN bien en FB.  
En su lugar, he utilizado las originales 1.0.5 recompiladas con GCC para su empleo en windows x32  
https://sourceforge.net/projects/tokamakp/  

Para ver los ejemplos podemos emplear el motor grafico "blitz3d_sdk" que emula los comandos del BLITZ3D  
que tengo en mi GITHUB:  
https://github.com/jepalza/FB_BLITZ3D  

de modo que permite convertir sin apenas cambios, los ejemplos del BB originales  
		
Nota:  
Solo he compilado la versión DEBUG, por que el ejemplo RALLY "necesita" las DEBUG  
para que funcionen los amortiguadores (el comando TOKJOINT_SetType con tipo 4)  
Diría que es un fallo de la version ULTIMA del tokamak 1.0.5 (por que NO HAY mas)  
		 
Nota:		 
Requiere las librerias GCC -> "libgcc_s_dw2-1.dll" y "libstdc++-6.dll"  
Esto es debido a que no he podido compilar las librerias Tokamak en modo estatico, y solo he podido hacerlo dinamico.  

![tokamak rally](https://github.com/jepalza/FB_TOKAMAK/blob/main/tokamak_fb.jpg)

